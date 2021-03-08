From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Mon, 08 Mar 2021 18:50:57 +0000
Message-ID: <104712.rc589665752@nixpkgs.nixlore.dev>
In-Reply-To: <104712.patch.0c0b84b48a64@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.patch.0c0b84b48a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r589665752
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wordlists/nmap.nix b/pkgs/tools/security/wordlists/nmap.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = "0b49f7f933577a1904f232bfc2d347553ed22860";
> +    sha256 = "sha256-rA6cd9K2uX8EfByTJ2u2/48U4SqD9IGs+3CLlfgxHE0=";
> +  } + "/nselib/data/passwords.lst";
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/share

This mkdir is unnecessary, because `install` is called with `-D` below.
```suggestion
```
