From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] zoom.us: darwin support
Date: Tue, 05 Apr 2022 18:35:05 +0000
Message-ID: <166428.rc843143653@nixpkgs.nixlore.dev>
In-Reply-To: <166428.rc843118544@nixpkgs.nixlore.dev>
References: <166428@nixpkgs.nixlore.dev> <166428.rc843118544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166428#discussion_r843143653
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -71,21 +89,43 @@ stdenv.mkDerivation rec {
> [...]
> +  x86_64-linux = ''
>      runHook preInstall
>      mkdir $out
>      tar -C $out -xf $src
>      mv $out/usr/* $out/
>      runHook postInstall
>    '';
> +  }.${stdenv.hostPlatform.system};

> it makes me look forward to folks having to modify all the definitions when someday in the future there is another OS to target!
> Happy to update again with the above patch if that is preferred, just let me know.


Another option, would be to use roughly:

```nix
installPhase = ''
  runHook preInstall
  ${rec {
    x86_64-darwin = ''
    '';
    # Same code, no need to rewrite
    aarch64-darwin = x86_64-darwin;
    x86_64-linux = ''
    '';
  }.${stdenv.system}}
```

Yes it'd be preferable, preferably do it now so you won't miss it when you'll rebase after #166085 .

> Thanks for the assistance here, I'm new to the language!

You are not bad at all!
