From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bespokesynth: update to latest commit
Date: Fri, 25 Aug 2023 15:03:40 +0000
Message-ID: <242698.rc1305782033@nixpkgs.nixlore.dev>
In-Reply-To: <242698.patch.bc42935fe312@nixpkgs.nixlore.dev>
References: <242698@nixpkgs.nixlore.dev> <242698.patch.bc42935fe312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242698#discussion_r1305782033
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
> @@ -58,28 +59,24 @@ let
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "BespokeSynth";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "sha256-PN0Q6/gI1PeMaF/8EZFGJdLR8JVHQZfWunAhOIQxkHw=";
> +    rev = "71134ce432dd15ae773cd49ac7c6e436d37e8a46";
> +    hash = "sha256-pEifqbzJYI0EnGRQL0a0hzNkUw4+ZE6mrMGUVngzTZY=";

I didn't pick up on the fact that when you force-pushed from bda87f7beedf33ce00bad49ad34025ccea373c02 to 179c1e2b601448d2a14f72218b8b17a0046cc5b8 , you went back to using an unstable commit without marking the `version` as such. 

https://github.com/BespokeSynth/BespokeSynth/commit/71134ce432dd15ae773cd49ac7c6e436d37e8a46 != https://github.com/BespokeSynth/BespokeSynth/releases/tag/v1.2.0 . 

If this is still supposed to be `version = "1.2.0"` then please revert the `rev` line to the format that was used before and change `hash` to what the actual hash of that version is:

```suggestion
    rev = "v${version}";
    hash = "sha256-baBZBRK8xbtnj/MJaTA036exLjvvucfrsk/Ue5oiG7c=";
```
