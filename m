From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sx: migrate to resholve.mkDerivation
Date: Wed, 15 Jun 2022 04:45:26 +0000
Message-ID: <177697.rc897529250@nixpkgs.nixlore.dev>
In-Reply-To: <177697.rc897411038@nixpkgs.nixlore.dev>
References: <177697@nixpkgs.nixlore.dev> <177697.rc897411038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177697#discussion_r897529250
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/sx/default.nix b/pkgs/tools/X11/sx/default.nix
> @@ -11,20 +18,28 @@ stdenv.mkDerivation rec {
> [...]
> -  postInstall = ''
> -    wrapProgram $out/bin/sx \
> -      --prefix PATH : ${lib.makeBinPath [ coreutils util-linux xorgserver xauth ]}
> -  '';
> +  solutions = {
> +    sx = {
> +      scripts = [ "bin/sx" ];
> +      interpreter = "${bash}/bin/sh";

Justification? We haven't really haggled this out yet.

I don't think I've ever seen any lucid documentation on the intended purpose of `runtimeShell` that would clarify whether it's appropriate here. 

The [upstream uses `/bin/sh`](https://github.com/Earnestly/sx/blob/2.1.7/sx#L1), so it seems odd to me to intentionally use `bin/bash` regardless of whether it's direct or through the `runtimeShell` abstraction.
