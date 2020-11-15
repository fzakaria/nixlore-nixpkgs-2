From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] OpenAFS 1.8 fixups
Date: Sun, 15 Nov 2020 02:57:18 +0000
Message-ID: <99379.rc523673653@nixpkgs.nixlore.dev>
In-Reply-To: <99379.patch.54a69eb80480@nixpkgs.nixlore.dev>
References: <99379@nixpkgs.nixlore.dev> <99379.patch.54a69eb80480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99379#discussion_r523673653
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openafs/1.8/default.nix b/pkgs/servers/openafs/1.8/default.nix
> @@ -44,19 +47,23 @@ stdenv.mkDerivation {
>  
>      ./regen.sh
>  
> +    for i in $(grep -l -R '/usr/bin/file\b' .); do
> +      echo "Patch /usr/bin/file in $i"
> +      substituteInPlace $i --replace "/usr/bin/file" "${stdenv.lib.getBin file}/bin/file"
> +    done

We tend to ignore this error since it happens in all autotools setups and does not harm.
