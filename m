From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvswitch: bump LTS version
Date: Mon, 09 May 2022 10:08:43 +0000
Message-ID: <149283.rc867850797@nixpkgs.nixlore.dev>
In-Reply-To: <149283.patch.677ce0b563d8@nixpkgs.nixlore.dev>
References: <149283@nixpkgs.nixlore.dev> <149283.patch.677ce0b563d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149283#discussion_r867850797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/openvswitch/lts.nix b/pkgs/os-specific/linux/openvswitch/lts.nix
> @@ -1,28 +1,26 @@
> [...]
>  
> -  nativeBuildInputs = [ autoconf libtool automake pkg-config makeWrapper ];
> -  buildInputs = [ util-linux openssl libcap_ng python2 perl procps which ];
> -
> -  preConfigure = "./boot.sh";
> +  nativeBuildInputs = [ pkg-config makeWrapper ];
> +  buildInputs = [ util-linux openssl libcap_ng pythonEnv
> +                  perl procps which ];

```suggestion
  buildInputs = [
    util-linux openssl libcap_ng pythonEnv
    perl procps which
  ];
```
