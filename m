From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver.py: delete VM state directory after test run
Date: Wed, 02 Sep 2020 10:22:18 +0000
Message-ID: <91046.c685568750@nixpkgs.nixlore.dev>
In-Reply-To: <91046@nixpkgs.nixlore.dev>
References: <91046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91046#issuecomment-685568750
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, this change is entirely inert: `os.path.is*file*` will always return `False` for the state _directory_, so this is dead code.
When I fix it…
```diff
diff --git a/third_party/nixpkgs/nixos/lib/test-driver/test-driver.py b/third_party/nixpkgs/nixos/lib/test-driver/test-driver.py
index 7b8d5803a..43281d5e8 100644
--- a/third_party/nixpkgs/nixos/lib/test-driver/test-driver.py
+++ b/third_party/nixpkgs/nixos/lib/test-driver/test-driver.py
@@ -778,7 +778,7 @@ class Machine:

     def cleanup_statedir(self) -> None:
         self.log("delete the VM state directory")
-        if os.path.isfile(self.state_dir):
+        if os.path.isdir(self.state_dir):
             shutil.rmtree(self.state_dir)

     def shutdown(self) -> None:
```
…it breaks everything:
```
>>> start_all()
starting all VMs
haproxy: starting vm
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/7lyxayhc23jpy8wljk2k62k5dgrdwzw4-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 874, in start_all
    machine.start()
  File "/nix/store/7lyxayhc23jpy8wljk2k62k5dgrdwzw4-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 713, in start
    self.monitor_socket = create_socket(monitor_path)
  File "/nix/store/7lyxayhc23jpy8wljk2k62k5dgrdwzw4-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 708, in create_socket
    s.bind(path)
FileNotFoundError: [Errno 2] No such file or directory

[Errno 2] No such file or directory
```
