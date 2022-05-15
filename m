From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq 0.6.6 -> 0.6.8
Date: Sun, 15 May 2022 00:07:01 +0000
Message-ID: <172270.rc873087802@nixpkgs.nixlore.dev>
In-Reply-To: <172270.patch.558f0c2e6190@nixpkgs.nixlore.dev>
References: <172270@nixpkgs.nixlore.dev> <172270.patch.558f0c2e6190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172270#discussion_r873087802
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
> @@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
>    dontBuild = true;
>  
>    nativeBuildInputs = [ makeWrapper autoPatchelfHook ];
> -  buildInputs = [ stdenv.cc.cc curl expat openssl zlib ];
> +  buildInputs = [ stdenv.cc.cc curl expat git openssl zlib ];

I think git should go in the postFixup phase bellow:
```diff
--- i/pkgs/applications/misc/logseq/default.nix
+++ w/pkgs/applications/misc/logseq/default.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation rec {
 
   postFixup = ''
     makeWrapper ${electron}/bin/electron $out/bin/${pname} \
+      --prefix PATH : ${lib.makeBinPath [ git ]} \
       --add-flags $out/share/${pname}/resources/app
   '';
 ```
besides that, LGTM
