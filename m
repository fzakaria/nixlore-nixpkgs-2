From: "Alex Zero" <joseph@marsden.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/security/vault-keys: init
Date: Tue, 06 Jul 2021 10:58:46 +0000
Message-ID: <129426.patch.7ee3b40c6504@nixpkgs.nixlore.dev>
In-Reply-To: <129426@nixpkgs.nixlore.dev>
References: <129426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129426/commits/7ee3b40c6504d9dc4c9dca0f16d6dd0ff200ad67
X-GitHub-Login: RealityAnomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../from_md/release-notes/rl-2111.section.xml |  11 +
 .../manual/release-notes/rl-2111.section.md   |   1 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/security/vault/key-render-wait.py |  64 +++
 nixos/modules/security/vault/keys.nix         | 420 ++++++++++++++++++
 5 files changed, 497 insertions(+)
 create mode 100644 nixos/modules/security/vault/key-render-wait.py
 create mode 100644 nixos/modules/security/vault/keys.nix

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
index 3a0dbcb0799b..78349b13fa52 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
@@ -64,6 +64,17 @@
           templating for Vault secrets. Available as
           <link xlink:href="options.html#opt-services.security.vault-agent.enable">services.security.vault-agent</link>.
         </para>
+        <itemizedlist spacing="compact">
+          <listitem>
+            <para>
+              A convenience module has been added to automatically issue
+              and renew different types of Vault secrets to machines.
+              This requires vault-agent to be enabled, and is available
+              as
+              <link xlink:href="options.html#opt-security.vault-keys">security.vault-keys</link>.
+            </para>
+          </listitem>
+        </itemizedlist>
       </listitem>
       <listitem>
         <para>
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index 468005a30e15..c7ee6707b579 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -19,6 +19,7 @@ In addition to numerous new and upgraded packages, this release has the followin
 - [ucarp](https://download.pureftpd.org/pub/ucarp/README), an userspace implementation of the Common Address Redundancy Protocol (CARP). Available as [networking.ucarp](options.html#opt-networking.ucarp.enable).
 
 - [vault-agent](https://www.vaultproject.io/docs/agent), a client daemon that handles auto-auth, caching, and templating for Vault secrets. Available as [services.security.vault-agent](options.html#opt-services.security.vault-agent.enable).
+  - A convenience module has been added to automatically issue and renew different types of Vault secrets to machines. This requires vault-agent to be enabled, and is available as [security.vault-keys](options.html#opt-security.vault-keys).
 
 - Users of flashrom should migrate to [programs.flashrom.enable](options.html#opt-programs.flashrom.enable) and add themselves to the `flashrom` group to be able to access programmers supported by flashrom.
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b7b86226b22d..dc615c187a3d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -215,6 +215,7 @@
   ./rename.nix
   ./security/acme.nix
   ./security/apparmor.nix
+  ./security/vault/keys.nix
   ./security/audit.nix
   ./security/auditd.nix
   ./security/ca.nix
diff --git a/nixos/modules/security/vault/key-render-wait.py b/nixos/modules/security/vault/key-render-wait.py
new file mode 100644
index 000000000000..083c61c04873
--- /dev/null
+++ b/nixos/modules/security/vault/key-render-wait.py
@@ -0,0 +1,64 @@
+#!/usr/bin/env python3
+# Waits for the specified keys to be created or modified
+
+import sys
+import argparse
+import inotify_simple
+from typing import List
+from pathlib import Path
+
+parser = argparse.ArgumentParser()
+parser.add_argument("-t", "--temp-files", type=str, help="Temporary key filenames to watch", default="")
+parser.add_argument("-s", "--sink-files", type=str, help="Sink key filenames to watch", default="")
+parser.add_argument("-d", "--keydir", type=str, help="The location of the keys", default="/run/vault-keys")
+parser.add_argument("-m", "--modify", action="store_true", help="Tracks modification rather than creation or deletion", default=False)
+args = parser.parse_args()
+
+EXIST_FLAGS = inotify_simple.flags.CREATE | inotify_simple.flags.MOVED_TO
+MODIFY_FLAGS = EXIST_FLAGS | inotify_simple.flags.MODIFY | inotify_simple.flags.DELETE
+
+# Wait for all keys to come into existence
+def wait_for_existence(files: List[str]):
+    root = Path(args.keydir)
+    inotify = inotify_simple.INotify()
+    inotify.add_watch(root, EXIST_FLAGS)
+
+    exist_map = dict((k, root.joinpath(k).exists()) for k in files)
+
+    while True:
+        if all(exist_map.values()):
+            break
+        for event in inotify.read():
+            if event.name in exist_map:
+                exist_map[event.name] = True
+
+    print("All keys now confirmed to be present.")
+
+def wait_for_modification(files: List[str]):
+    root = Path(args.keydir)
+    inotify = inotify_simple.INotify()
+    inotify.add_watch(root, MODIFY_FLAGS)
+
+    while True:
+        exit = False
+        for event in inotify.read():
+            if event.name in files:
+                exit = True
+        if exit:
+            break
+
+    print("Key modified or deleted. Process will now exit.")
+
+# temporary key names are i.e ".sso-site-private.tmp"
+temp_files = args.temp_files.split(",")
+sink_files = args.sink_files.split(",")
+
+root = Path(args.keydir)
+
+if args.modify:
+    wait_for_modification(temp_files)
+else:
+    if all(list(map(lambda f: root.joinpath(f).exists(), sink_files))):
+        print("All sink files already present. Skipping existence check.")
+        exit(0)
+    wait_for_existence(temp_files)
diff --git a/nixos/modules/security/vault/keys.nix b/nixos/modules/security/vault/keys.nix
new file mode 100644
index 000000000000..924c2daf8391
--- /dev/null
+++ b/nixos/modules/security/vault/keys.nix
@@ -0,0 +1,420 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+let
+  formatConsulParams = attrs: (concatStringsSep " " (
+    flip mapAttrsToList attrs (key: value: ("\"${key}=${value}\""))
+  ));
+
+  backendToDefName = backend: if (backend == "kv") then "secret" else backend;
+
+  createConsulTemplates = key:
+    let
+      # figure out what backend we're going to use
+      backendFilter = filterAttrs (n: v: v != null) key.backends;
+      backendCount = length (attrNames backendFilter);
+      backendName = if (backendCount > 0) then (head (attrNames backendFilter)) else null;
+      backend = if (backendCount > 0) then (head (attrValues backendFilter)) else null;
+
+      type = backendName;
+      name = if (key.backendName != null) then key.backendName else backendToDefName backendName;
+
+      # info shared between all templates
+      keyInfo =
+        if type == "kv" then {
+          addr = "${name}/data/${backend.path}";
+          params = { };
+        } else if type == "pki" then {
+          addr = "${name}/issue/${backend.policy}";
+          params = { "common_name" = backend.commonName; };
+        } else null;
+
+      # template outputs for each type
+      keyTmpls =
+        if key.template != null then [{
+          body = key.template;
+        }] else if type == "kv" then [{
+          body = [ "{{ .Data.data | toJSON }}" ];
+        }] else if type == "pki" then
+          (
+            let
+              # repr of the certificate
+              certLines = [
+                "{{- .Data.certificate }}"
+              ] ++ (optional backend.fullChain [
+                "{{- if index .Data \"ca_chain\" }}"
+                "{{- range $cert := .Data.ca_chain }}\n{{ $cert }}{{ end }}"
+                "{{- end }}"
+              ]);
+
+              # repr of the private key
+              keyLines = [
+                "{{- .Data.private_key }}"
+              ];
+            in
+            # whether to split or bundle them together
+            if backend.bundle then [{
+              body = certLines ++ [ "" ] ++ keyLines;
+            }] else [
+              {
+                suffix = "public";
+                body = certLines;
+              }
+              {
+                suffix = "private";
+                body = keyLines;
+              }]
+          ) else null;
+
+      # final template generator
+    in
+    assert (assertMsg (backendCount == 1)) "vault key ${key.name}: exactly one backend must be specified";
+
+    forEach keyTmpls (template: rec {
+      suffix = if template ? suffix then template.suffix else null;
+      id = if (suffix != null) then "${key.name}-${template.suffix}" else key.name;
+
+      text = concatStringsSep "\n" (flatten [
+        "{{- with secret \"${keyInfo.addr}\" ${formatConsulParams keyInfo.params} }}"
+        template.body
+        "{{- end }}"
+      ]);
+    });
+
+  backendTypes = {
+    kv = types.submodule ({ config, ... }: {
+      options = {
+        path = mkOption {
+          default = null;
+          type = types.nullOr types.str;
+          description = "Path to the key/value key in Vault.";
+        };
+
+        field = mkOption {
+          default = null;
+          type = types.nullOr types.str;
+          description = "Default key/value field to use.";
+        };
+      };
+    });
+
+    pki = types.submodule ({ config, ... }: {
+      options = {
+        policy = mkOption {
+          type = types.str;
+          description = "Name of the PKI policy in Vault.";
+        };
+
+        bundle = mkOption {
+          default = false;
+          type = types.bool;
+          description = "Whether to bundle both the certificate and private key into one file.";
+        };
+
+        commonName = mkOption {
+          type = types.str;
+          description = "Common name of the certificate.";
+        };
+
+        fullChain = mkOption {
+          default = true;
+          type = types.bool;
+          description = "Includes the full certificate chain.";
+        };
+      };
+    });
+  };
+
+  sinkType = types.submodule ({ config, name, ... }: {
+    options = {
+      name = mkOption {
+        default = name;
+        type = types.str;
+        description = "Name of the destination file. Default is to use the sink name.";
+      };
+
+      user = mkOption {
+        default = "root";
+        type = types.str;
+        description = "The user which will be the owner of the key file.";
+      };
+
+      group = mkOption {
+        default = "root";
+        type = types.str;
+        description = "The group that will be set for the key file.";
+      };
+
+      permissions = mkOption {
+        default = "0600";
+        example = "0640";
+        type = types.str;
+        description = ''
+          The default permissions to set for the key file, needs to be in the
+          format accepted by ``chmod(1)``.
+        '';
+      };
+
+      kv = {
+        field = mkOption {
+          default = null;
+          type = types.nullOr types.str;
+          description = "The key/value field that this sink should pull from.";
+        };
+      };
+    };
+  });
+
+  keyType = types.submodule ({ config, name, ... }: {
+    options = {
+      name = mkOption {
+        example = "secret-123";
+        default = name;
+        type = types.str;
+        description = "The name of the key.";
+      };
+
+      folder = mkOption {
+        default = "/run/vault-keys";
+        type = types.str;
+        description = "The location to render the key to.";
+      };
+
+      template = mkOption {
+        default = null;
+        type = types.nullOr types.lines;
+        description = "Specifies a custom HCL template to render the key. Overrides built-in sink renderers.";
+      };
+
+      backends = {
+        kv = mkOption {
+          default = null;
+          type = types.nullOr backendTypes.kv;
+          description = "Configuration for the KeyValues backend.";
+        };
+
+        pki = mkOption {
+          default = null;
+          type = types.nullOr backendTypes.pki;
+          description = "Configuration for the PKI backend.";
+        };
+      };
+
+      backendName = mkOption {
+        default = null;
+        example = "pki_int";
+        type = types.nullOr types.str;
+        description = "The name of the Vault backend. Default is to use the default name for the backend type.";
+      };
+
+      # TODO: We need to get vault-agent to reload whenever this changes, how?
+      sinks = mkOption {
+        default = { "${name}" = { }; };
+        type = types.attrsOf sinkType;
+        description = "List of sink configurations that describe how to render this key to a file. If not set, the key name will be used.";
+      };
+
+      postRenew = {
+        command = mkOption {
+          default = "";
+          type = types.str;
+          description = "Optional command to run after the key is renewed.";
+        };
+
+        restart = mkOption {
+          default = false;
+          type = types.bool;
+          description = "Whether to automatically restart or reload systemd units when the key is renewed.";
+        };
+      };
+
+      dependency = {
+        units = mkOption {
+          default = [ ];
+          example = "[ \"nginx\" ]";
+          type = types.listOf types.str;
+          description = "Dependent systemd units for the key.";
+        };
+      };
+
+      external = mkOption {
+        default = false;
+        type = types.bool;
+        description = "Specifies that this key will be pushed externally by a tool rather than being pulled by the host's agent.";
+      };
+    };
+  });
+
+  # build all the vault agent templates for a key
+  buildAgentTemplates = key:
+    let
+      defaults = {
+        createDestDirs = false;
+        sandboxPath = key.folder;
+      };
+    in
+    (forEach key.templates (template: ({
+      sourceFile = pkgs.writeText "vault-key-${template.id}.ctmpl" template.text;
+      destFile = "${key.folder}/.${template.id}.tmp";
+    } // defaults)));
+
+  # builds the final set of keys
+  finalKeys = (flip mapAttrs config.security.vault-keys (_: key: key // { templates = createConsulTemplates key; }));
+in
+{
+  options = {
+    security.vault-keys = mkOption {
+      default = { };
+      type = types.attrsOf keyType;
+      description = "Attributes of vault keys to deploy.";
+    };
+
+    reflection.vault-keys = mkOption {
+      default = finalKeys;
+      type = types.attrs;
+      description = "Allows extration of template values by an external script.";
+    };
+  };
+
+  config = mkIf (length (attrNames config.security.vault-keys) > 0) {
+    services.vault-agent.templates =
+      let
+        # exclude keys marked as external as they do not use the agent
+        keys = filterAttrs (k: v: v.external == false) finalKeys;
+      in
+      flatten (flip mapAttrsToList keys (_: key: buildAgentTemplates key));
+
+    users.users = (listToAttrs (flatten (flip mapAttrsToList finalKeys (_: key:
+      (flip mapAttrsToList (flip filterAttrs key.sinks (_: sink: sink.user != "root")) (_: sink: (nameValuePair sink.user { extraGroups = [ "keys" ]; })))
+    ))));
+
+    systemd.services = # create a service for every key
+      (listToAttrs (flip mapAttrsToList finalKeys (_: key: {
+        name = "vault-key-${key.name}";
+        value =
+          let
+            # the default template
+            default = head key.templates;
+
+            keyRenderWait = pkgs.writeScriptBin "key-render-wait" (builtins.readFile ./key-render-wait.py);
+
+            # filenames for the temporary files and target sink files
+            tempFileNames = concatStringsSep "," (map (template: ".${template.id}.tmp") key.templates);
+            sinkFileNames = concatStringsSep "," (flatten (flip mapAttrsToList key.sinks (_: sink:
+              if (key.template == null && ((length key.templates) > 1)) then (map (t: "${sink.name}-${t.suffix}") key.templates) else sink.name
+            )));
+          in
+          {
+            description = "Vault key activation service";
+
+            before = key.dependency.units;
+            after = [ "vault-agent.target" ];
+            wants = [ "vault-agent.target" ];
+            wantedBy = [ "multi-user.target" ] ++ key.dependency.units;
+
+            path = with pkgs; [
+              (python3.withPackages (p: with p; [
+                inotify-simple
+              ]))
+            ];
+
+            serviceConfig = {
+              Restart = "always";
+              RestartSec = "100ms";
+              TimeoutStartSec = "infinity";
+            };
+
+            preStart = ''
+              # Wait for create/move if any keys don't exist here
+              ${keyRenderWait}/bin/key-render-wait -t "${tempFileNames}" -s "${sinkFileNames}" -d "${key.folder}"
+            '';
+
+            script = ''
+              set -euo pipefail
+
+              # if the key's folder does not exist, create it
+              if [[ ! -d "${key.folder}" ]]; then
+                  mkdir -p "${key.folder}"
+                  chmod -R 0600 "${key.folder}"
+              fi
+
+              # we are now DONE waiting for all the keys
+              # finally render them
+            ${concatStringsSep "\n" (flatten ([
+              (flip mapAttrsToList key.sinks (_: sink:
+              let
+              buildKey = render: dest: id:
+              let
+                  tempFile = "${key.folder}/.${id}.tmp";
+              in
+              # if the temp file doesn't exist, don't attempt to render and instead use the old version
+              ''
+                if [[ -f "${tempFile}" ]]; then
+                    rm -rf "${dest}"
+                    ${render}
+                    chmod ${sink.permissions} "${dest}"
+                    chown "${sink.user}:${sink.group}" "${dest}"
+                fi
+              '';
+
+              buildStandaloneKey =
+              let
+                  dest = "${key.folder}/${sink.name}";
+              in
+              buildKey ''cp "${key.folder}/.${default.id}.tmp" "${dest}"'' dest default.id;
+              in
+              # we're always standalone if the parent key is overriding with a custom template
+              if key.template != null then buildStandaloneKey
+
+              # composite keys (suffixed with template suffix)
+              else if (length key.templates) > 1 then
+              (forEach key.templates (template:
+              let
+                  dest = "${key.folder}/${sink.name}-${template.suffix}";
+              in
+              buildKey ''cp "${key.folder}/.${template.id}.tmp" "${dest}"'' dest template.id))
+
+              # special for key/value keys (file per field)
+              else if (key.backends.kv != null) then
+              let
+                  dest = "${key.folder}/${sink.name}";
+              in
+                  buildKey ''cat "${key.folder}/.${default.id}.tmp" | ${pkgs.jq}/bin/jq -j -r '.["${sink.kv.field}"]' > "${dest}"'' dest default.id
+
+                  # fallback to regular
+                  else buildStandaloneKey))
+
+                  # remove the temporary files, but not for external keys as we might need to re-render them
+                  # TODO: could we actually just do this for all keys, i.e. not remove the tempfiles?
+                  (optional (key.external == false) (forEach key.templates (template: ''rm -f "${key.folder}/.${template.id}.tmp"'')))
+              ]))}
+
+              # perform actions on dependent units
+              ${concatStrings (if key.postRenew.restart then
+              (forEach key.dependency.units (unit: (
+              ''
+                systemctl reload-or-restart ${unit} --no-block
+              ''
+              ))) else [ ])}
+
+              ${key.postRenew.command}
+
+              # Wait for key modification and exit if so
+              ${keyRenderWait}/bin/key-render-wait -m -t "${tempFileNames}" -d "${key.folder}"
+            '';
+          };
+      }))) //
+
+      # default systemd options
+      {
+        vault-agent.serviceConfig.ReadWritePaths = "/run/vault-keys";
+      };
+
+    system.activationScripts.vault-keys =
+      let script = ''
+        mkdir -p /run/vault-keys -m 0770
+        chown root:keys /run/vault-keys
+      '';
+      in stringAfter [ "users" "groups" ] "source ${pkgs.writeText "setup-vault-keys.sh" script}";
+  };
+}
