From: "cueaz" <cueaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnn: fix file mime opts on darwin
Date: Sat, 29 Jul 2023 17:11:21 +0000
Message-ID: <243519.rc1278343031@nixpkgs.nixlore.dev>
In-Reply-To: <243519.rc1278269138@nixpkgs.nixlore.dev>
References: <243519@nixpkgs.nixlore.dev> <243519.rc1278269138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243519#discussion_r1278343031
X-GitHub-Login: cueaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/nnn/default.nix b/pkgs/applications/file-managers/nnn/default.nix
> @@ -34,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    patches = [
> +    ./darwin-fix-file-mime-opts.patch

I added some comments according to the guideline. This issue is Nix-specific, so there is no PR on upstream. The Nix file command has different options from the macOS-default one, which is why nnn is not working correctly.
