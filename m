From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runitor: init at 0.9.2
Date: Sat, 30 Apr 2022 20:44:26 +0000
Message-ID: <170566.c1114051261@nixpkgs.nixlore.dev>
In-Reply-To: <170566@nixpkgs.nixlore.dev>
References: <170566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170566#issuecomment-1114051261
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know why, yet, but the tests experience a network failure on the ofborg builders... I don't have much time to look into why that is this weekend, so... For the moment, would you mind disabling the tests (or even just those specific tests, if possible...)? Feel free to add a `TODO(cole-h): figure out why tests fail loopback networking in ofborg` comment above it, if you so desire. (FWIW: It builds just fine on my local machine, no networking issues whatsoever.)

Alright. I was gonna skip these tests but then I hit a bug in `go-modules/generic/default.nix` w.r.t how `$checkFlags` is passed to `buildGoDir` helper, which doesn't expect more than 2 parameters but a checkFlags list may get expanded to a space separated string, which will get interpreted as multiple arguments. Will send a PR for that as well.

```
diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index 502a981596e..dd829e8dbd6 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -244,7 +244,7 @@ let
       runHook preCheck
░
       for pkg in $(getGoDirs test); do
-        buildGoDir test $checkFlags "$pkg"
+        buildGoDir "test $checkFlags" "$pkg"
       done
░
       runHook postCheck

```
