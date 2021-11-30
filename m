From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rsyscall: init at 0.0.3
Date: Tue, 30 Nov 2021 17:30:35 +0000
Message-ID: <145809.rc759508290@nixpkgs.nixlore.dev>
In-Reply-To: <145809.rc754348669@nixpkgs.nixlore.dev>
References: <145809@nixpkgs.nixlore.dev> <145809.rc754348669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145809#discussion_r759508290
X-GitHub-Login: SuperSandro2000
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

could we fix this in preCheck? Otherwise please add a comment that the next person is not asking the same question again.
