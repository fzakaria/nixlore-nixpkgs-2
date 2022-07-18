From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/etcd: refactor, tests and bumps
Date: Mon, 18 Jul 2022 21:56:33 +0000
Message-ID: <146331.rc923894290@nixpkgs.nixlore.dev>
In-Reply-To: <146331.patch.94750bb69f70@nixpkgs.nixlore.dev>
References: <146331@nixpkgs.nixlore.dev> <146331.patch.94750bb69f70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146331#discussion_r923894290
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etcd/3.5.nix b/pkgs/servers/etcd/3.5.nix
> @@ -39,6 +39,8 @@ let
>      ldflags = [ "-X go.etcd.io/etcd/api/v3/version.GitSHA=GitNotFound" ];
>  
>      meta = commonMeta;
> +
> +    passthru.tests = { inherit (nixosTests) etcd etcd-cluster; };

Sorry, I should have specified that this needs to be in the main derivation so ofborg will test it automatically.

```diff
diff --git a/pkgs/servers/etcd/3.5.nix b/pkgs/servers/etcd/3.5.nix
index 643eafaa353..6420ca87f3a 100644
--- a/pkgs/servers/etcd/3.5.nix
+++ b/pkgs/servers/etcd/3.5.nix
@@ -39,8 +39,6 @@ let
     ldflags = [ "-X go.etcd.io/etcd/api/v3/version.GitSHA=GitNotFound" ];
 
     meta = commonMeta;
-
-    passthru.tests = { inherit (nixosTests) etcd etcd-cluster; };
   };
 
   etcdutl = buildGoModule rec {
@@ -76,6 +74,8 @@ symlinkJoin {
   version = etcdVersion;
   meta = commonMeta;
 
+  passthru.tests = { inherit (nixosTests) etcd etcd-cluster; };
+
   paths = [
     etcdserver
     etcdutl
```
