From: "Thomas Baggaley" <tom@baggale.yt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] test-driver: respect timeout in wait_until_fails
Date: Tue, 13 Jun 2023 04:15:50 +0000
Message-ID: <237475.patch.491efa0b3e7e@nixpkgs.nixlore.dev>
In-Reply-To: <237475@nixpkgs.nixlore.dev>
References: <237475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237475/commits/491efa0b3e7e6708d6a923ea7f7ec7c33ad12c97
X-GitHub-Login: tbaggaley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `wait_until_fails` was not passing through its `timeout` argument to
  the internal `retry` function, hence was always using 900 seconds (the
  default timeout for `retry`) rather than the user-specified value.
---
 nixos/lib/test-driver/test_driver/machine.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
index 1d1d5bef9bf4..ff2cbe4109bc 100644
--- a/nixos/lib/test-driver/test_driver/machine.py
+++ b/nixos/lib/test-driver/test_driver/machine.py
@@ -641,7 +641,7 @@ class Machine:
             return status != 0
 
         with self.nested(f"waiting for failure: {command}"):
-            retry(check_failure)
+            retry(check_failure, timeout)
             return output
 
     def wait_for_shutdown(self) -> None:
