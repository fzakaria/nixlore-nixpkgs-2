From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/test-driver: add wait_before_entry to polling_condition
Date: Wed, 27 Apr 2022 14:35:33 +0000
Message-ID: <170636.patch.1db0dcdfec9c@nixpkgs.nixlore.dev>
In-Reply-To: <170636@nixpkgs.nixlore.dev>
References: <170636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170636/commits/1db0dcdfec9c927ce83011451c69c2ee5e78289f
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/test_driver/driver.py | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
index e32f6810ca87..19b889759884 100644
--- a/nixos/lib/test-driver/test_driver/driver.py
+++ b/nixos/lib/test-driver/test_driver/driver.py
@@ -202,6 +202,7 @@ class Driver:
         *,
         seconds_interval: float = 2.0,
         description: Optional[str] = None,
+        wait_before_entry: bool = False,
     ) -> Union[Callable[[Callable], ContextManager], ContextManager]:
         driver = self
 
@@ -212,8 +213,15 @@ class Driver:
                     seconds_interval,
                     description,
                 )
+                self.wait_before_entry = wait_before_entry
 
             def __enter__(self) -> None:
+                if self.wait_before_entry:
+                    with rootlog.nested(
+                        f"waiting before entering polling condition {self.condition.description}"
+                    ):
+                        retry(lambda x: self.condition.check(force=True))
+
                 driver.polling_conditions.append(self.condition)
 
             def __exit__(self, a, b, c) -> None:  # type: ignore
