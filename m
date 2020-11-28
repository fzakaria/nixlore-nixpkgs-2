From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uudeview: don't hardeningDisable format
Date: Sat, 28 Nov 2020 20:49:47 +0000
Message-ID: <99403.rc532105153@nixpkgs.nixlore.dev>
In-Reply-To: <99403.patch.60f8a42d3aa8@nixpkgs.nixlore.dev>
References: <99403@nixpkgs.nixlore.dev> <99403.patch.60f8a42d3aa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99403#discussion_r532105153
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/uudeview/default.nix b/pkgs/tools/misc/uudeview/default.nix
> @@ -1,18 +1,35 @@
> [...]
> +    # format hardening
> +    (fetchpatch {
> +      url = "https://raw.githubusercontent.com/OpenMandrivaAssociation/uudeview/master/uudeview-0.5.20-fix-str-fmt.patch";
> +      sha256 = "1iyvpn3p0fmq3l1qidvgp7xfiwwj05649yycah4a7bynnz7y4xjh";
> +    })
> +  ];
> +
> +  patchFlags = [ "-p0" ]; # needed for fetched patch

You don't need this flag or a change in the existing patch if you use `fetchpatch { ...; extraPrefix = ""; }` in the `fetchpatch` call (make sure to update the `sha256` when you do).
