From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rsyscall: init at 0.0.3
Date: Mon, 22 Nov 2021 22:27:55 +0000
Message-ID: <145809.rc754681687@nixpkgs.nixlore.dev>
In-Reply-To: <145809.rc754348669@nixpkgs.nixlore.dev>
References: <145809@nixpkgs.nixlore.dev> <145809.rc754348669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145809#discussion_r754681687
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rsyscall/default.nix b/pkgs/development/python-modules/rsyscall/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  ];
> +  # skipping tests because:
> +  # ssh: the build user's login shell is /noshell
> +  # net: /dev/net/tun doesn't exist
> +  # nix: can't use Nix in the build sandbox
> +  # pgid: /proc/sys/kernel/ns_last_pid doesn't exist
> +  # fuse: /dev/fuse doesn't exist
> +  checkPhase = ''

pytestCheckHook has a bug/feature where it runs against the source tree rather than the installed version of the package. I'm not sure if that is intended - but it won't work here because there's a compiled Python extension in the installed version which is not in the source tree.
