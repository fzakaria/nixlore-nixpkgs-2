From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ZTS: init zfs test suite nixos tests (WIP)
Date: Sun, 22 Aug 2021 05:54:17 +0000
Message-ID: <110873.rc693446837@nixpkgs.nixlore.dev>
In-Reply-To: <110873.patch.f82ce38d56a5@nixpkgs.nixlore.dev>
References: <110873@nixpkgs.nixlore.dev> <110873.patch.f82ce38d56a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110873#discussion_r693446837
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zfs-tests.nix b/nixos/tests/zfs-tests.nix
> @@ -0,0 +1,221 @@
> [...]
> +      # Maybe FHS environment would be better?
> +    '';
> +    postInstall = (oldAttrs.postInstall or "") + ''
> +      # Ensure that the tests are not deleted.
> +      # This is a requirement.
> +      ls $zfs_tests/share/zfs/zfs-tests || exit 1
> +    '';
> +  });

Could this not be integrated into the main ZFS drv as a test variant? Rebuilding ZFS isn't too bad however, it's very cheap.
