From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sun, 09 Jul 2023 15:14:48 +0000
Message-ID: <224881.rc1257499812@nixpkgs.nixlore.dev>
In-Reply-To: <224881@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1257499812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pihole-ftl/default.nix b/pkgs/tools/networking/pihole-ftl/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  patches = [
> +    ./0000-fix-readline-linking.patch
> +  ];
> +
> +  nativeBuildInputs = [ cmake xxd ];
> +
> +  propagatedBuildInputs = [ gmp libidn nettle readline ncurses ];

```suggestion
  buildInputs = [ gmp libidn nettle readline ncurses ];
```
the shared objects sould automatically get a reference to those
