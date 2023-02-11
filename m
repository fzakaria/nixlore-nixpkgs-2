From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste: init at 0.4.6
Date: Sat, 11 Feb 2023 01:14:33 +0000
Message-ID: <215626.rc1103464475@nixpkgs.nixlore.dev>
In-Reply-To: <215626.rc1103223994@nixpkgs.nixlore.dev>
References: <215626@nixpkgs.nixlore.dev> <215626.rc1103223994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215626#discussion_r1103464475
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/celeste/default.nix b/pkgs/applications/networking/sync/celeste/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    pushd $cargoDepsCopy/librclone-sys
> +    oldHash=$(sha256sum build.rs | cut -d " " -f 1)
> +    patch -p2 < ${./librclone-path.patch}
> +    substituteInPlace build.rs \
> +      --subst-var-by librclone ${librclone}

It's very confusing that https://github.com/trevyn/librclone isn't called librclone-rs.
