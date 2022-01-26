From: =?utf-8?q?Ma=C3=ABlys_Bras_de_fer?= <mae.bdf@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] sdboot-builder: use SystemIdentifier where appropriate
Date: Wed, 26 Jan 2022 02:24:59 +0000
Message-ID: <156798.patch.8f33ef1dbcaa@nixpkgs.nixlore.dev>
In-Reply-To: <156798@nixpkgs.nixlore.dev>
References: <156798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156798/commits/8f33ef1dbcaa0e034bc8676a0f008d7f63886a60
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../systemd-boot/systemd-boot-builder.py      | 74 +++++++++----------
 1 file changed, 37 insertions(+), 37 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index 5b34b8d374f4..a3ec26694515 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -28,16 +28,16 @@ def copy_if_not_exists(source: str, dest: str) -> None:
         shutil.copyfile(source, dest)
 
 
-def generation_dir(profile: Optional[str], generation: int) -> str:
-    if profile:
-        return "/nix/var/nix/profiles/system-profiles/%s-%d-link" % (profile, generation)
+def generation_dir(gen: SystemIdentifier) -> str:
+    if gen.profile:
+        return "/nix/var/nix/profiles/system-profiles/%s-%d-link" % (gen.profile, gen.generation)
     else:
-        return "/nix/var/nix/profiles/system-%d-link" % (generation)
+        return "/nix/var/nix/profiles/system-%d-link" % (gen.generation)
 
-def system_dir(profile: Optional[str], generation: int, specialisation: Optional[str]) -> str:
-    d = generation_dir(profile, generation)
-    if specialisation:
-        return os.path.join(d, "specialisation", specialisation)
+def system_dir(gen: SystemIdentifier) -> str:
+    d = generation_dir(gen)
+    if gen.specialisation:
+        return os.path.join(d, "specialisation", gen.specialisation)
     else:
         return d
 
@@ -48,34 +48,34 @@ initrd {initrd}
 options {kernel_params}
 """
 
-def generation_conf_filename(profile: Optional[str], generation: int, specialisation: Optional[str]) -> str:
+def generation_conf_filename(gen: SystemIdentifier) -> str:
     pieces = [
         "nixos",
-        profile or None,
+        gen.profile,
         "generation",
-        str(generation),
-        f"specialisation-{specialisation}" if specialisation else None,
+        str(gen.generation),
+        f"specialisation-{gen.specialisation}" if gen.specialisation else None,
     ]
     return "-".join(p for p in pieces if p) + ".conf"
 
 
-def write_loader_conf(profile: Optional[str], generation: int, specialisation: Optional[str]) -> None:
+def write_loader_conf(gen: SystemIdentifier) -> None:
     with open("@efiSysMountPoint@/loader/loader.conf.tmp", 'w') as f:
         if "@timeout@" != "":
             f.write("timeout @timeout@\n")
-        f.write("default %s\n" % generation_conf_filename(profile, generation, specialisation))
+        f.write("default %s\n" % generation_conf_filename(gen))
         if not @editor@:
             f.write("editor 0\n");
         f.write("console-mode @consoleMode@\n");
     os.rename("@efiSysMountPoint@/loader/loader.conf.tmp", "@efiSysMountPoint@/loader/loader.conf")
 
 
-def profile_path(profile: Optional[str], generation: int, specialisation: Optional[str], name: str) -> str:
-    return os.path.realpath("%s/%s" % (system_dir(profile, generation, specialisation), name))
+def profile_path(gen: SystemIdentifier, name: str) -> str:
+    return os.path.realpath("%s/%s" % (system_dir(gen), name))
 
 
-def copy_from_profile(profile: Optional[str], generation: int, specialisation: Optional[str], name: str, dry_run: bool = False) -> str:
-    store_file_path = profile_path(profile, generation, specialisation, name)
+def copy_from_profile(gen: SystemIdentifier, name: str, dry_run: bool = False) -> str:
+    store_file_path = profile_path(gen, name)
     suffix = os.path.basename(store_file_path)
     store_dir = os.path.basename(os.path.dirname(store_file_path))
     efi_file_path = "/efi/nixos/%s-%s.efi" % (store_dir, suffix)
@@ -105,26 +105,26 @@ def describe_generation(generation_dir: str) -> str:
     return description
 
 
-def write_entry(profile: Optional[str], generation: int, specialisation: Optional[str], machine_id: str) -> None:
-    kernel = copy_from_profile(profile, generation, specialisation, "kernel")
-    initrd = copy_from_profile(profile, generation, specialisation, "initrd")
+def write_entry(gen: SystemIdentifier, machine_id: str) -> None:
+    kernel = copy_from_profile(gen, "kernel")
+    initrd = copy_from_profile(gen, "initrd")
     try:
-        append_initrd_secrets = profile_path(profile, generation, specialisation, "append-initrd-secrets")
+        append_initrd_secrets = profile_path(gen, "append-initrd-secrets")
         subprocess.check_call([append_initrd_secrets, "@efiSysMountPoint@%s" % (initrd)])
     except FileNotFoundError:
         pass
     entry_file = "@efiSysMountPoint@/loader/entries/%s" % (
-        generation_conf_filename(profile, generation, specialisation))
-    generation_dir = os.readlink(system_dir(profile, generation, specialisation))
+        generation_conf_filename(gen))
+    generation_dir = os.readlink(system_dir(gen))
     tmp_path = "%s.tmp" % (entry_file)
     kernel_params = "init=%s/init " % generation_dir
 
     with open("%s/kernel-params" % (generation_dir)) as params_file:
         kernel_params = kernel_params + params_file.read()
     with open(tmp_path, 'w') as f:
-        f.write(BOOT_ENTRY.format(profile=" [" + profile + "]" if profile else "",
-                    specialisation=" (%s)" % specialisation if specialisation else "",
-                    generation=generation,
+        f.write(BOOT_ENTRY.format(profile=" [" + gen.profile + "]" if gen.profile else "",
+                    specialisation=" (%s)" % gen.specialisation if gen.specialisation else "",
+                    generation=gen.generation,
                     kernel=kernel,
                     initrd=initrd,
                     kernel_params=kernel_params,
@@ -158,12 +158,12 @@ def get_generations(profile: Optional[str] = None) -> list[SystemIdentifier]:
     return configurations[-configurationLimit:]
 
 
-def get_specialisations(profile: Optional[str], generation: int, _: Optional[str]) -> list[SystemIdentifier]:
+def get_specialisations(gen: SystemIdentifier) -> list[SystemIdentifier]:
     specialisations_dir = os.path.join(
-            system_dir(profile, generation, None), "specialisation")
+            system_dir(gen), "specialisation")
     if not os.path.exists(specialisations_dir):
         return []
-    return [SystemIdentifier(profile, generation, spec) for spec in os.listdir(specialisations_dir)]
+    return [SystemIdentifier(gen.profile, gen.generation, spec) for spec in os.listdir(specialisations_dir)]
 
 
 def remove_old_entries(gens: list[SystemIdentifier]) -> None:
@@ -171,8 +171,8 @@ def remove_old_entries(gens: list[SystemIdentifier]) -> None:
     rex_generation = re.compile("^@efiSysMountPoint@/loader/entries/nixos.*-generation-(.*)\.conf$")
     known_paths = []
     for gen in gens:
-        known_paths.append(copy_from_profile(*gen, "kernel", True))
-        known_paths.append(copy_from_profile(*gen, "initrd", True))
+        known_paths.append(copy_from_profile(gen, "kernel", True))
+        known_paths.append(copy_from_profile(gen, "initrd", True))
     for path in glob.iglob("@efiSysMountPoint@/loader/entries/nixos*-generation-[1-9]*.conf"):
         try:
             if rex_profile.match(path):
@@ -268,11 +268,11 @@ def main() -> None:
     remove_old_entries(gens)
     for gen in gens:
         try:
-            write_entry(*gen, machine_id)
-            for specialisation in get_specialisations(*gen):
-                write_entry(*specialisation, machine_id)
-            if os.readlink(system_dir(*gen)) == args.default_config:
-                write_loader_conf(*gen)
+            write_entry(gen, machine_id)
+            for specialisation in get_specialisations(gen):
+                write_entry(specialisation, machine_id)
+            if os.readlink(system_dir(gen)) == args.default_config:
+                write_loader_conf(gen)
         except OSError as e:
             profile = f"profile '{gen.profile}'" if gen.profile else "default profile"
             print("ignoring {} in the list of boot entries because of the following error:\n{}".format(profile, e), file=sys.stderr)
