From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] editor config checks
Date: Wed, 20 Oct 2021 02:06:25 +0000
Message-ID: <142282.patch.7e0abb67d512@nixpkgs.nixlore.dev>
In-Reply-To: <142282@nixpkgs.nixlore.dev>
References: <142282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142282/commits/7e0abb67d512970c6f06f5d7a909f4cab5552937
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../systemd-environment-and-secrets.section.md            | 2 +-
 .../development/systemd-handling-dependencies.section.md  | 8 ++++----
 .../development/systemd-state-management.section.md       | 2 +-
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/doc/manual/development/systemd-environment-and-secrets.section.md b/nixos/doc/manual/development/systemd-environment-and-secrets.section.md
index 99fc7087b7fd..c63395977ffe 100644
--- a/nixos/doc/manual/development/systemd-environment-and-secrets.section.md
+++ b/nixos/doc/manual/development/systemd-environment-and-secrets.section.md
@@ -29,4 +29,4 @@ Note that this requires your application to read secrets from a file.
 If your service can only read secrets through environment variables, the best alternative is to ask the end user to pass an `environmentFile` containing the secrets.
 
 If your service reads secrets from a configuration file, you can use the `script` attribute of your systemd service to populate that file with the secrets before starting the service.
-[example in nixpkgs](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/lemmy.nix#L172)
\ No newline at end of file
+[example in nixpkgs](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/lemmy.nix#L172)
diff --git a/nixos/doc/manual/development/systemd-handling-dependencies.section.md b/nixos/doc/manual/development/systemd-handling-dependencies.section.md
index b8c1d3d6b8a2..8563b34e2d08 100644
--- a/nixos/doc/manual/development/systemd-handling-dependencies.section.md
+++ b/nixos/doc/manual/development/systemd-handling-dependencies.section.md
@@ -3,8 +3,8 @@
 When a systemd service A depends on another service B.
 There are 3 choices to make
 wants vs requires vs bindsTo:
-- use `wants = [ "B" ];`, if service A can start even if B fails. Systemd will try to start B but will start A even in case of a failure of B. 
-- use `requires = [ "B" ];`, if service A will not start without B. Systemd will try to start B and will not start A in case B fails. 
+- use `wants = [ "B" ];`, if service A can start even if B fails. Systemd will try to start B but will start A even in case of a failure of B.
+- use `requires = [ "B" ];`, if service A will not start without B. Systemd will try to start B and will not start A in case B fails.
 - use `bindsTo = [ "B" ];`, if service A should be shutdown in case of a failure of B.
 
 After:
@@ -20,7 +20,7 @@ Note that `wants,requires,bindsTo` are orthogonal to `after`. The most common oc
 - Web-app dependency on a database. If the web-app cannot start without the database, use `requires` and `after`. If you would rather have it operate even without a database use `wants` and `after`. [example in nixpkgs](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/lemmy.nix#L169)
 - Database migration and setup script for a web-app. It is common to make a service for database setup and migration. This service should be `partOf` the webapp service as everytime the webapp is restarted, this service should be restarted as well.
 [example in nixpkgs](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/lemmy.nix#L214)
-- A web-app has two separate services, a UI and a server. The ui `requires` `after` the server. [example in nixpkgs](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/lemmy.nix#L205) 
+- A web-app has two separate services, a UI and a server. The ui `requires` `after` the server. [example in nixpkgs](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/lemmy.nix#L205)
 
 
-Note there are many other settings, for a complete reference and more detailed explanations, see the [systemd manual section](https://man.archlinux.org/man/systemd.unit.5#%5BUNIT%5D_SECTION_OPTIONS)
\ No newline at end of file
+Note there are many other settings, for a complete reference and more detailed explanations, see the [systemd manual section](https://man.archlinux.org/man/systemd.unit.5#%5BUNIT%5D_SECTION_OPTIONS)
diff --git a/nixos/doc/manual/development/systemd-state-management.section.md b/nixos/doc/manual/development/systemd-state-management.section.md
index 680008c0d25a..c3c1e285aa58 100644
--- a/nixos/doc/manual/development/systemd-state-management.section.md
+++ b/nixos/doc/manual/development/systemd-state-management.section.md
@@ -1,6 +1,6 @@
 ## State management {#sec-systemd-state-management}
 
-State refers to files and directories for config or running a service. 
+State refers to files and directories for config or running a service.
 A special section is dedicated at the end regarding databases.
 
 TODO: section on RuntimeDir, StateDir, WorkingDir
