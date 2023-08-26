From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: herbstluftwm
Date: Sat, 26 Aug 2023 19:44:28 +0000
Message-ID: <248973.c1694489365@nixpkgs.nixlore.dev>
In-Reply-To: <248973@nixpkgs.nixlore.dev>
References: <248973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248973#issuecomment-1694489365
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After bisecting and testing a bit, the culprit is this PR https://github.com/NixOS/nixpkgs/pull/241220.
(I'm not sure why `nixpkgs-review` built only `xorg.*` packages…)
I just tried to revert these commits and the test passes.
I guess the issue is on herbstluftwm's side after an update of X libraries. I'm checking with upstream: https://github.com/herbstluftwm/herbstluftwm/issues/1560

In the meantime, if you assume failing this test is not a problem, you can use this patch:
```patch
diff --git a/pkgs/applications/window-managers/herbstluftwm/default.nix b/pkgs/applications/window-managers/herbstluftwm/default.nix
index 7bfe0f992746..4269fe09bbb2 100644
--- a/pkgs/applications/window-managers/herbstluftwm/default.nix
+++ b/pkgs/applications/window-managers/herbstluftwm/default.nix
@@ -87,6 +87,7 @@ stdenv.mkDerivation rec {
     "test_autostart" # $PATH problems
     "test_wmexec_to_other" # timeouts in sandbox
     "test_rules" # timeouts
+    "test_complete_keybind_offers_additional_mods_without_duplication"
   ];

   passthru = {
```
Or use:
```nix
herbstluftwm.overrideAttrs (_: o: { disabledTests = o.disabledTests ++ [ "test_complete_keybind_offers_additional_mods_without_duplication" ]; })`
```

Otherwise, you can revert the commit from the xorg update PR but expect a lot of unwanted builds.
