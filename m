From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cliphist: init at 0.1.0
Date: Tue, 21 Sep 2021 04:08:54 +0000
Message-ID: <138752.rc712680487@nixpkgs.nixlore.dev>
In-Reply-To: <138752.patch.2e4ab91111f4@nixpkgs.nixlore.dev>
References: <138752@nixpkgs.nixlore.dev> <138752.patch.2e4ab91111f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138752#discussion_r712680487
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/cliphist/default.nix b/pkgs/tools/wayland/cliphist/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "sentriz";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-CZW7dhOd7E74VNjnvhxvSSUZQtbkGi4uRUM9YQCuJZw=";
> +  };
> +
> +  vendorSha256 = "sha256-rxE4fNS3THWAfqIpKLPQ+a9dl1fDnIlMfvblb7JqfBc=";

Can you double-check this vendor hash?

I get:
```
hash mismatch in fixed-output derivation '/nix/store/99jsd1iagz05g5wrybrpydagwbw2y3pw-cliphist-0.1.0-go-modules':
  wanted: sha256:05vwdar6zrgngr68k763aybmvbzrs2rjhad2gs07ak5psiy3h4dg
  got:    sha256:1qq37jbjcw4w91g13w7xa1f337r5v8xpxzs6qbih26r4zc795cjj
```
