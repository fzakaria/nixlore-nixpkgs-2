From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: 2.6.1 -> 2.6.2
Date: Thu, 13 Oct 2022 21:34:34 +0000
Message-ID: <195845.c1278202916@nixpkgs.nixlore.dev>
In-Reply-To: <195845@nixpkgs.nixlore.dev>
References: <195845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195845#issuecomment-1278202916
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi :)

As of https://github.com/caddyserver/caddy/pull/5072 (released in [v2.6.2](https://github.com/caddyserver/caddy/releases/tag/v2.6.2)) there is an official way to manually specify a string for `caddy version`.
So https://github.com/NixOS/nixpkgs/blob/5740e49c4f76151111d4ea8074a7bf2312993539/pkgs/servers/caddy/inject_version.diff which has been introduced in #192351 is no longer needed.

See my local work tree, which is based on 7753479ab76df51c0c549e1b5c72237eeeb6f115:

```diff
diff --git a/pkgs/servers/caddy/default.nix b/pkgs/servers/caddy/default.nix
index 17b452ce0bb..37d6b7251a3 100644
--- a/pkgs/servers/caddy/default.nix
+++ b/pkgs/servers/caddy/default.nix
@@ -28,15 +28,11 @@ buildGoModule {
 
   vendorSha256 = "sha256-YxGXk3Q1qw6uZxrGc8l2lKExP2GP+nm3eYbHDoEbgdY=";
 
-  patches = [
-    ./inject_version.diff
-  ];
-
   subPackages = [ "cmd/caddy" ];
 
   ldflags = [
     "-s" "-w"
-    "-X github.com/caddyserver/caddy/v2.ShortVersion=${version}"
+    "-X github.com/caddyserver/caddy/v2.CustomVersion=${version}"
   ];
 
   nativeBuildInputs = [ installShellFiles ];
```

```
❯ git log --oneline -n1
7753479ab76 (HEAD, refs/nixpkgs-review/1) caddy: 2.6.1 -> 2.6.2
❯ nix-build -A caddy
/nix/store/pnxw54k96wrj6lbyvmphn42qjnscxng2-caddy-2.6.2
❯ ./result/bin/caddy version
2.6.2
```
