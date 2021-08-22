From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ZTS: init zfs test suite nixos tests (WIP)
Date: Sun, 22 Aug 2021 08:06:52 +0000
Message-ID: <110873.rc693462189@nixpkgs.nixlore.dev>
In-Reply-To: <110873.patch.f82ce38d56a5@nixpkgs.nixlore.dev>
References: <110873@nixpkgs.nixlore.dev> <110873.patch.f82ce38d56a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110873#discussion_r693462189
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zfs-tests.nix b/nixos/tests/zfs-tests.nix
> @@ -0,0 +1,221 @@
> [...]
> +          "zfs",
> +          # 00:04
> +          "zfs_sysfs",
> +          # 04:54
> +          # "zpool_add",
> +          # 03:06
> +          # "zpool_reopen",
> +      ]

If we have to manually specify which tests to run, it'd probably be a good idea to run the longer tests in separate drvs. This way they can be run in parallel/distributed fashion and the total length isn't much of an issue.

I implemented that here: https://github.com/Atemu/nixpkgs/tree/init/zts
