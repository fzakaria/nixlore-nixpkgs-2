From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubo: 0.22.0 -> 0.23.0
Date: Thu, 12 Oct 2023 21:43:57 +0000
Message-ID: <259745.rc1357455048@nixpkgs.nixlore.dev>
In-Reply-To: <259745.rc1357453074@nixpkgs.nixlore.dev>
References: <259745@nixpkgs.nixlore.dev> <259745.rc1357453074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259745#discussion_r1357455048
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/kubo/default.nix b/pkgs/applications/networking/kubo/default.nix
> @@ -33,9 +33,9 @@ buildGoModule rec {
>  
>    postPatch = ''
>      substituteInPlace 'misc/systemd/ipfs.service' \
> -      --replace '/usr/bin/ipfs' "$out/bin/ipfs"
> +      --replace '/usr/local/bin/ipfs' "$out/bin/ipfs"
>      substituteInPlace 'misc/systemd/ipfs-hardened.service' \
> -      --replace '/usr/bin/ipfs' "$out/bin/ipfs"

Well that patch only affects the systemd units, so you didn't actually test that. You could open the unit files in the out path and see that the path to the ipfs binary is replaced properly. Or you could observe that `substituteInPlace` does not complain that it could not find anything.
