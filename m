From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ejabberd: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 22:36:26 +0000
Message-ID: <601561.patch.f9011947270f@nixpkgs.nixlore.dev>
In-Reply-To: <601561@nixpkgs.nixlore.dev>
References: <601561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601561/commits/f9011947270ff989cef5aa9b04a333e8724b788b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ej/ejabberd/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
index b64bacf1a615..6b30461bd7f6 100644
--- a/pkgs/by-name/ej/ejabberd/package.nix
+++ b/pkgs/by-name/ej/ejabberd/package.nix
@@ -146,9 +146,13 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "ejabberd";
   version = "26.09";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     autoreconfHook
+    beamPackages.erlang # erl, erlc and epmd
     (rebar3WithPlugins {
       plugins = [
         provider_asn1
