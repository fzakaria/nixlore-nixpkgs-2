From: "Casey Marshall" <git@cmars.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix(protonvpn-cli): protonvpn-cli depends on dbus-python
Date: Sat, 11 Jun 2022 15:41:39 +0000
Message-ID: <177303.patch.f63a20b6fc9c@nixpkgs.nixlore.dev>
In-Reply-To: <177303@nixpkgs.nixlore.dev>
References: <177303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177303/commits/f63a20b6fc9c3d911b8208bb93cdbfe9a8f04bb5
X-GitHub-Login: cmars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

protonvpn-cli does not work without dbus-python. This adds the
dependency. Without this patch:

```
$ protonvpn-cli status
Traceback (most recent call last):
  File "/nix/store/4lyfsgv6ik3i8d861fds7bc5s4hnqyfw-protonvpn-cli-3.11.1/bin/.protonvpn-cli-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/4lyfsgv6ik3i8d861fds7bc5s4hnqyfw-protonvpn-cli-3.11.1/lib/python3.9/site-packages/protonvpn_cli/main.py", line 21, in main
    ProtonVPNCLI()
  File "/nix/store/4lyfsgv6ik3i8d861fds7bc5s4hnqyfw-protonvpn-cli-3.11.1/lib/python3.9/site-packages/protonvpn_cli/cli.py", line 65, in __init__
    res = getattr(self, args.command)()
  File "/nix/store/4lyfsgv6ik3i8d861fds7bc5s4hnqyfw-protonvpn-cli-3.11.1/lib/python3.9/site-packages/protonvpn_cli/cli.py", line 174, in status
    return self.cli_wrapper.status()
  File "/nix/store/4lyfsgv6ik3i8d861fds7bc5s4hnqyfw-protonvpn-cli-3.11.1/lib/python3.9/site-packages/protonvpn_cli/cli_wrapper.py", line 857, in status
    if not self.protonvpn.get_active_protonvpn_connection():
  File "/nix/store/1jhp3mgs9f21nrgb58gy3qg7gjrqq44v-python3.9-protonvpn-nm-lib-3.9.0/lib/python3.9/site-packages/protonvpn_nm_lib/api.py", line 407, in get_active_protonvpn_connection
    return self._env.connection_backend\
  File "/nix/store/1jhp3mgs9f21nrgb58gy3qg7gjrqq44v-python3.9-protonvpn-nm-lib-3.9.0/lib/python3.9/site-packages/protonvpn_nm_lib/core/environment.py", line 43, in connection_backend
    from .connection_backend import ConnectionBackend
  File "/nix/store/1jhp3mgs9f21nrgb58gy3qg7gjrqq44v-python3.9-protonvpn-nm-lib-3.9.0/lib/python3.9/site-packages/protonvpn_nm_lib/core/connection_backend/__init__.py", line 1, in <module>
    from .nm_client import nm_client # noqa
  File "/nix/store/1jhp3mgs9f21nrgb58gy3qg7gjrqq44v-python3.9-protonvpn-nm-lib-3.9.0/lib/python3.9/site-packages/protonvpn_nm_lib/core/connection_backend/nm_client/nm_client.py", line 3, in <module>
    from dbus.mainloop.glib import DBusGMainLoop
ModuleNotFoundError: No module named 'dbus'
```
---
 pkgs/applications/networking/protonvpn-cli/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/protonvpn-cli/default.nix b/pkgs/applications/networking/protonvpn-cli/default.nix
index f247b5d14824..8e28c537679e 100644
--- a/pkgs/applications/networking/protonvpn-cli/default.nix
+++ b/pkgs/applications/networking/protonvpn-cli/default.nix
@@ -3,6 +3,7 @@
 , pythonOlder
 , fetchFromGitHub
 , protonvpn-nm-lib
+, dbus-python
 , pythondialog
 , dialog
 }:
@@ -23,6 +24,7 @@ buildPythonApplication rec {
 
   propagatedBuildInputs = [
     protonvpn-nm-lib
+    dbus-python
     pythondialog
     dialog
   ];
