From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] booster: init at 0.9
Date: Sun, 27 Nov 2022 23:07:47 +0000
Message-ID: <203017.rc1033026614@nixpkgs.nixlore.dev>
In-Reply-To: <203017.patch.468460793593@nixpkgs.nixlore.dev>
References: <203017@nixpkgs.nixlore.dev> <203017.patch.468460793593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203017#discussion_r1033026614
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/booster/default.nix b/pkgs/applications/system/booster/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace init/main.go --replace "/usr/bin/fsck" "${unixtools.fsck}/bin/fsck"
> +  '';
> +
> +  # integration tests are run against the current kernel
> +  doCheck = false;
> +
> +  nativeBuildInputs = [ kbd makeWrapper lz4 xz ];

I am pretty sure we want to move kbd, lz4 and xz to buildInputs.
