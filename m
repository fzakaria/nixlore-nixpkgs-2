From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: avoid extra lines in pam files
Date: Fri, 12 Nov 2021 23:36:56 +0000
Message-ID: <145574.rc748641555@nixpkgs.nixlore.dev>
In-Reply-To: <145574.rc748517780@nixpkgs.nixlore.dev>
References: <145574@nixpkgs.nixlore.dev> <145574.rc748517780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145574#discussion_r748641555
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -370,156 +370,262 @@ let
> [...]
> -              "account sufficient ${pam_krb5}/lib/security/pam_krb5.so"}
> -          ${optionalString cfg.googleOsLoginAccountVerification ''
> +        (
> +          ''
> +            # Account management.
> +            account required pam_unix.so
> +          '' +
> +          optionalString use_ldap

Not tested:

```diff
diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
index c180af75bb1..1f02c9867fb 100644
--- a/nixos/modules/security/pam.nix
+++ b/nixos/modules/security/pam.nix
@@ -1015,78 +1015,76 @@ in
     security.apparmor.includes."abstractions/pam" = let
       isEnabled = test: fold or false (map test (attrValues config.security.pam.services));
       in
-      lib.concatMapStringsSep "\n"
+      (lib.concatMapStringsSep "\n"
         (name: "r ${config.environment.etc."pam.d/${name}".source},")
-        (attrNames config.security.pam.services) +
-      ''
-      mr ${getLib pkgs.pam}/lib/security/pam_filter/*,
-      mr ${getLib pkgs.pam}/lib/security/pam_*.so,
-      r ${getLib pkgs.pam}/lib/security/,
-      '' +
-      optionalString use_ldap ''
-         mr ${pam_ldap}/lib/security/pam_ldap.so,
-      '' +
-      optionalString config.services.sssd.enable ''
-        mr ${pkgs.sssd}/lib/security/pam_sss.so,
-      '' +
-      optionalString config.krb5.enable ''
-        mr ${pam_krb5}/lib/security/pam_krb5.so,
-        mr ${pam_ccreds}/lib/security/pam_ccreds.so,
-      '' +
-      optionalString (isEnabled (cfg: cfg.googleOsLoginAccountVerification)) ''
-        mr ${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_login.so,
-        mr ${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_admin.so,
-      '' +
-      optionalString (isEnabled (cfg: cfg.googleOsLoginAuthentication)) ''
-        mr ${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_login.so,
-      '' +
-      optionalString (config.security.pam.enableSSHAgentAuth
-                     && isEnabled (cfg: cfg.sshAgentAuth)) ''
-        mr ${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so,
-      '' +
-      optionalString (isEnabled (cfg: cfg.fprintAuth)) ''
-        mr ${pkgs.fprintd}/lib/security/pam_fprintd.so,
-      '' +
-      optionalString (isEnabled (cfg: cfg.u2fAuth)) ''
-        mr ${pkgs.pam_u2f}/lib/security/pam_u2f.so,
-      '' +
-      optionalString (isEnabled (cfg: cfg.usbAuth)) ''
-        mr ${pkgs.pam_usb}/lib/security/pam_usb.so,
-      '' +
-      optionalString (isEnabled (cfg: cfg.oathAuth)) ''
-        "mr ${pkgs.oathToolkit}/lib/security/pam_oath.so,
-      '' +
-      optionalString (isEnabled (cfg: cfg.yubicoAuth)) ''
-        mr ${pkgs.yubico-pam}/lib/security/pam_yubico.so,
-      '' +
-      optionalString (isEnabled (cfg: cfg.duoSecurity.enable)) ''
-        mr ${pkgs.duo-unix}/lib/security/pam_duo.so,
-      '' +
-      optionalString (isEnabled (cfg: cfg.otpwAuth)) ''
-        mr ${pkgs.otpw}/lib/security/pam_otpw.so,
-      '' +
-      optionalString config.security.pam.enableEcryptfs ''
-        mr ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so,
-      '' +
-      optionalString (isEnabled (cfg: cfg.pamMount)) ''
-        mr ${pkgs.pam_mount}/lib/security/pam_mount.so,
-      '' +
-      optionalString (isEnabled (cfg: cfg.enableGnomeKeyring)) ''
-        mr ${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so,
-      '' +
-      optionalString (isEnabled (cfg: cfg.startSession)) ''
-        mr ${pkgs.systemd}/lib/security/pam_systemd.so,
-      '' +
-      optionalString (isEnabled (cfg: cfg.enableAppArmor)
-                     && config.security.apparmor.enable) ''
-        mr ${pkgs.apparmor-pam}/lib/security/pam_apparmor.so,
-      '' +
-      optionalString (isEnabled (cfg: cfg.enableKwallet)) ''
-        mr ${pkgs.plasma5Packages.kwallet-pam}/lib/security/pam_kwallet5.so,
-      '' +
-      optionalString config.virtualisation.lxc.lxcfs.enable ''
-        mr ${pkgs.lxc}/lib/security/pam_cgfs.so
-      '';
+          (attrNames config.security.pam.services)) +
+      (lib.concatStringsSep "\n" (lib.remove "" [
+        ''
+          mr ${getLib pkgs.pam}/lib/security/pam_filter/*,
+          mr ${getLib pkgs.pam}/lib/security/pam_*.so,
+          r ${getLib pkgs.pam}/lib/security/,
+        ''
+        (optionalString use_ldap "mr ${pam_ldap}/lib/security/pam_ldap.so,")
+        (optionalString config.services.sssd.enable "mr ${pkgs.sssd}/lib/security/pam_sss.so,")
+        (optionalString config.krb5.enable ''
+          mr ${pam_krb5}/lib/security/pam_krb5.so,
+          mr ${pam_ccreds}/lib/security/pam_ccreds.so,
+        '')
+        (optionalString (isEnabled (cfg: cfg.googleOsLoginAccountVerification)) ''
+          mr ${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_login.so,
+          mr ${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_admin.so,
+        '')
+        (optionalString (isEnabled (cfg: cfg.googleOsLoginAuthentication)) ''
+          mr ${pkgs.google-compute-engine-oslogin}/lib/pam_oslogin_login.so,
+        '')
+        (optionalString (config.security.pam.enableSSHAgentAuth
+                         && isEnabled (cfg: cfg.sshAgentAuth)) ''
+          mr ${pkgs.pam_ssh_agent_auth}/libexec/pam_ssh_agent_auth.so,
+        '')
+        (optionalString (isEnabled (cfg: cfg.fprintAuth)) ''
+          mr ${pkgs.fprintd}/lib/security/pam_fprintd.so,
+        '')
+        (optionalString (isEnabled (cfg: cfg.u2fAuth)) ''
+          mr ${pkgs.pam_u2f}/lib/security/pam_u2f.so,
+        '')
+        (optionalString (isEnabled (cfg: cfg.usbAuth)) ''
+          mr ${pkgs.pam_usb}/lib/security/pam_usb.so,
+        '')
+        (optionalString (isEnabled (cfg: cfg.oathAuth)) ''
+          "mr ${pkgs.oathToolkit}/lib/security/pam_oath.so,
+        '')
+        (optionalString (isEnabled (cfg: cfg.yubicoAuth)) ''
+          mr ${pkgs.yubico-pam}/lib/security/pam_yubico.so,
+        '')
+        (optionalString (isEnabled (cfg: cfg.duoSecurity.enable)) ''
+          mr ${pkgs.duo-unix}/lib/security/pam_duo.so,
+        '')
+        (optionalString (isEnabled (cfg: cfg.otpwAuth)) ''
+          mr ${pkgs.otpw}/lib/security/pam_otpw.so,
+        '')
+        (optionalString config.security.pam.enableEcryptfs ''
+          mr ${pkgs.ecryptfs}/lib/security/pam_ecryptfs.so,
+        '')
+        (optionalString (isEnabled (cfg: cfg.pamMount)) ''
+          mr ${pkgs.pam_mount}/lib/security/pam_mount.so,
+        '')
+        (optionalString (isEnabled (cfg: cfg.enableGnomeKeyring)) ''
+          mr ${pkgs.gnome3.gnome-keyring}/lib/security/pam_gnome_keyring.so,
+        '')
+        (optionalString (isEnabled (cfg: cfg.startSession)) ''
+          mr ${pkgs.systemd}/lib/security/pam_systemd.so,
+        '')
+        (optionalString (isEnabled (cfg: cfg.enableAppArmor)
+                         && config.security.apparmor.enable) ''
+          mr ${pkgs.apparmor-pam}/lib/security/pam_apparmor.so,
+        '')
+        (optionalString (isEnabled (cfg: cfg.enableKwallet)) ''
+          mr ${pkgs.plasma5Packages.kwallet-pam}/lib/security/pam_kwallet5.so,
+        '')
+        (optionalString config.virtualisation.lxc.lxcfs.enable ''
+          mr ${pkgs.lxc}/lib/security/pam_cgfs.so
+        '')
+      ]));
   };

 }
```
