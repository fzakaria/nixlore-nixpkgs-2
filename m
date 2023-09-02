From: "Andrew Bruce" <me@andrewbruce.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mixRelease: use C.UTF-8 locale
Date: Sat, 02 Sep 2023 15:37:18 +0000
Message-ID: <252960.patch.87ee7d31d483@nixpkgs.nixlore.dev>
In-Reply-To: <252960@nixpkgs.nixlore.dev>
References: <252960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252960/commits/87ee7d31d4839850c0f806ba45f152a5219efe8e
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid the following during mix releases:

```
warning: the VM is running with native name encoding of latin1 which may
cause Elixir to malfunction as it expects utf8. Please ensure your
locale is set to UTF-8 (which can be verified by running "locale" in
your shell)
```
---
 pkgs/development/beam-modules/mix-release.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
index 1d40da27ecbac..0f070cce7ad32 100644
--- a/pkgs/development/beam-modules/mix-release.nix
+++ b/pkgs/development/beam-modules/mix-release.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation (overridable // {
   # some older dependencies still use rebar
   MIX_REBAR = "${rebar}/bin/rebar";
   MIX_REBAR3 = "${rebar3}/bin/rebar3";
+  LC_ALL = "C.UTF-8";
 
   postUnpack = ''
     export HEX_HOME="$TEMPDIR/hex"
