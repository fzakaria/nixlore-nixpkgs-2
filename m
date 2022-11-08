From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caliper: init add 2.8.0
Date: Tue, 08 Nov 2022 11:29:38 +0000
Message-ID: <198721.rc1016495415@nixpkgs.nixlore.dev>
In-Reply-To: <198721.patch.3265d559d2fa@nixpkgs.nixlore.dev>
References: <198721@nixpkgs.nixlore.dev> <198721.patch.3265d559d2fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198721#discussion_r1016495415
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/caliper/default.nix b/pkgs/development/libraries/caliper/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +    lib.optional libunwindSupport libunwind ++
> +    lib.optional elfutilsSupport elfutils ++
> +
> +    # These shouldn't be both provided
> +    lib.optional withOpenmpi openmpi ++
> +    lib.optional withMpich mpich;
> +
> +  # TODO how do these translate over (and is it needed)?

You probably want to set them to paths in the nix store. If they are required I can't tell you.
