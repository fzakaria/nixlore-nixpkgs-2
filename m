From: "Joseph Heyburn" <jdheyburn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] healthchecks: Create superuser idempotently
Date: Mon, 29 Aug 2022 18:51:15 +0000
Message-ID: <188843.patch.c9ecab1ded68@nixpkgs.nixlore.dev>
In-Reply-To: <188843@nixpkgs.nixlore.dev>
References: <188843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188843/commits/c9ecab1ded680daeb6d9a2d6146b4d050b2ef509
X-GitHub-Login: jdheyburn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit will:
- create a superuser if the environment variables SUPERUSER_EMAIL and SUPERUSER_PASSWORD_FILE are set
- read from environment variable EMAIL_HOST_PASSWORD_FILE and set it to EMAIL_HOST_PASSWORD
  - this prevents the secret appearing in /nix/store
---
 .../services/web-apps/healthchecks.nix        | 10 +++++--
 .../servers/web-apps/healthchecks/default.nix | 27 +++++++++++++++++++
 2 files changed, 35 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
index e58cc6f202be..5bf624c832b1 100644
--- a/nixos/modules/services/web-apps/healthchecks.nix
+++ b/nixos/modules/services/web-apps/healthchecks.nix
@@ -98,15 +98,20 @@ in
       description = ''
         Environment variables which are read by healthchecks <literal>(local)_settings.py</literal>.
 
-        Settings which are explictly covered in options bewlow, are type-checked and/or transformed
+        Settings which are explictly covered in options below, are type-checked and/or transformed
         before added to the environment, everything else is passed as a string.
 
         See <link xlink:href="">https://healthchecks.io/docs/self_hosted_configuration/</link>
         for a full documentation of settings.
 
-        We add two variables to this list inside the packages <literal>local_settings.py.</literal>
+        We add three variables to this list inside the packages <literal>local_settings.py.</literal>
+        - EMAIL_HOST_PASSWORD_FILE to read EMAIL_HOST_PASSWORD from a file at runtime and keep it out of /nix/store.
         - STATIC_ROOT to set a state directory for dynamically generated static files.
         - SECRET_KEY_FILE to read SECRET_KEY from a file at runtime and keep it out of /nix/store.
+
+        Additionally, a superuser can be created if SUPERUSER_EMAIL and SUPERUSER_PASSWORD_FILE
+        are defined. SUPERUSER_PASSWORD_FILE should be a file containing the desired superuser password.
+        On application start up this user is created if it does not exist.
       '';
       type = types.submodule {
         freeformType = types.attrsOf types.str;
@@ -191,6 +196,7 @@ in
             ${pkg}/opt/healthchecks/manage.py collectstatic --no-input
             ${pkg}/opt/healthchecks/manage.py remove_stale_contenttypes --no-input
             ${pkg}/opt/healthchecks/manage.py compress
+            ${pkg}/opt/healthchecks/manage.py shell < ${pkg}/opt/healthchecks/hc/create_superuser.py
           '';
 
           serviceConfig = commonConfig // {
diff --git a/pkgs/servers/web-apps/healthchecks/default.nix b/pkgs/servers/web-apps/healthchecks/default.nix
index 2f0f3740ca55..19f9859c8243 100644
--- a/pkgs/servers/web-apps/healthchecks/default.nix
+++ b/pkgs/servers/web-apps/healthchecks/default.nix
@@ -57,6 +57,32 @@ py.pkgs.buildPythonApplication rec {
     if SECRET_KEY_FILE:
         with open(SECRET_KEY_FILE, "r") as file:
             SECRET_KEY = file.readline()
+    EMAIL_HOST_PASSWORD_FILE = os.getenv("EMAIL_HOST_PASSWORD_FILE")
+    if EMAIL_HOST_PASSWORD_FILE:
+        with open(EMAIL_HOST_PASSWORD_FILE, "r") as file:
+            EMAIL_HOST_PASSWORD = file.readline()
+  '';
+
+  # Thanks to linuxserver.io for this code block: https://github.com/linuxserver/docker-healthchecks/blob/master/root/etc/cont-init.d/30-config#L116
+  createSuperuser = writeText "create_superuser.py" ''
+    from django.contrib.auth.models import User;
+    from hc.accounts.views import _make_user;
+    import os
+    SUPERUSER_EMAIL = os.getenv("SUPERUSER_EMAIL")
+    SUPERUSER_PASSWORD_FILE = os.getenv("SUPERUSER_PASSWORD_FILE")
+    if SUPERUSER_PASSWORD_FILE:
+        with open(SUPERUSER_PASSWORD_FILE, "r") as file:
+            SUPERUSER_PASSWORD = file.readline()
+    if SUPERUSER_EMAIL and SUPERUSER_PASSWORD:
+        if User.objects.filter(email=SUPERUSER_EMAIL).count()==0:
+            user = _make_user(SUPERUSER_EMAIL);
+            user.set_password(SUPERUSER_PASSWORD);
+            user.is_staff = True;
+            user.is_superuser = True;
+            user.save();
+            print('Superuser created.');
+        else:
+            print('Superuser creation skipped. Already exists.');
   '';
 
   installPhase = ''
@@ -64,6 +90,7 @@ py.pkgs.buildPythonApplication rec {
     cp -r . $out/opt/healthchecks
     chmod +x $out/opt/healthchecks/manage.py
     cp ${localSettings} $out/opt/healthchecks/hc/local_settings.py
+    cp ${createSuperuser} $out/opt/healthchecks/hc/create_superuser.py
   '';
 
   passthru = {
