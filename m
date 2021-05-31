From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lowdown: fix aarch64-darwin by removing deprecated sandbox
Date: Mon, 31 May 2021 02:14:50 +0000
Message-ID: <125004.rc642171379@nixpkgs.nixlore.dev>
In-Reply-To: <125004.patch.47c2be0ad02b@nixpkgs.nixlore.dev>
References: <125004@nixpkgs.nixlore.dev> <125004.patch.47c2be0ad02b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125004#discussion_r642171379
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/lowdown/default.nix b/pkgs/tools/typesetting/lowdown/default.nix
> @@ -30,6 +33,9 @@ stdenv.mkDerivation rec {
>  
>    patches = lib.optional (!stdenv.hostPlatform.isStatic) ./shared.patch;
>  
> +  doInstallCheck = stdenv.hostPlatform == stdenv.buildPlatform;
> +  installCheckPhase = "echo '# TEST' > test.md; $out/bin/lowdown test.md";

```suggestion
  installCheckPhase = ''
    runHook preInstallCheck
    echo '# TEST' > test.md
    lowdown test.md
    runHook postInstallCheck
  '';
```
