From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.elementary-camera: 6.0.3 -> 6.1.0
Date: Sat, 04 Jun 2022 03:12:08 +0000
Message-ID: <176179.c1146512398@nixpkgs.nixlore.dev>
In-Reply-To: <176179@nixpkgs.nixlore.dev>
References: <176179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176179#issuecomment-1146512398
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://logs.nix.ci/?key=nixos/nixpkgs.176179&attempt_id=00a78ef3-4363-4a82-b561-39ee507a3e4a

```
Found 1 error in 1 file (checked 1 source file)
error: builder for '/nix/store/y91a8cclnhi8bq0g2nv8ql19vm7k6hak-nixos-test-driver-pantheon.drv' failed with exit code 1;
       last 5 log lines:
       > testScriptWithTypes:54: error: Argument 1 to "send_chars" of "Machine" has
       > incompatible type "str"; expected "List[str]"
       >         machine.send_chars("foobar\n")
       >                            ^
       > Found 1 error in 1 file (checked 1 source file)
       For full logs, run 'nix log /nix/store/y91a8cclnhi8bq0g2nv8ql19vm7k6hak-nixos-test-driver-pantheon.drv'.
error: 1 dependencies of derivation '/nix/store/1g138615wikzvy7n2yp8lmc955k6pffy-vm-test-run-pantheon.drv' failed to build
```

*Let me see which PR breaks the Pantheon test* :see_no_evil: 

---

- Update: it should be something betweeen https://github.com/NixOS/nixpkgs/compare/63c45ddaf871f30a48009244346be64c10445938...7f5523d1333ca8ec626612e17cb8f63c9a621450
- Update: likely #171280, I believe this should affect some other tests as well
- Update: Maybe we need to update `nixos/lib/test-driver/test_driver/machine.py`:

```diff
-    def send_chars(self, chars: List[str]) -> None:
+    def send_chars(self, chars: str) -> None:
```
