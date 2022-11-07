From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.05] netatalk: FreeBSD patchset 3.1.13_3, critical fix
Date: Mon, 07 Nov 2022 02:34:00 +0000
Message-ID: <198513.rc1014956469@nixpkgs.nixlore.dev>
In-Reply-To: <198513.patch.30ae46ffd776@nixpkgs.nixlore.dev>
References: <198513@nixpkgs.nixlore.dev> <198513.patch.30ae46ffd776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198513#discussion_r1014956469
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/netatalk/default.nix b/pkgs/tools/filesystems/netatalk/default.nix
> @@ -22,6 +21,69 @@ stdenv.mkDerivation rec {
> [...]
> +  ];
> +
> +  postPatch = ''
> +    # freeBSD patches are -p0
> +    for i in $freeBSDPatches ; do
> +      patch -p0 < $i
> +    done
> +  '';

```suggestion
  patchFlags = [ "-p0" ];
 ```
