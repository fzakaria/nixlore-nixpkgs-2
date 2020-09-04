From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/croc: init
Date: Fri, 04 Sep 2020 04:23:07 +0000
Message-ID: <93629.rc483377586@nixpkgs.nixlore.dev>
In-Reply-To: <93629.rc459054351@nixpkgs.nixlore.dev>
References: <93629@nixpkgs.nixlore.dev> <93629.rc459054351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93629#discussion_r483377586
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/croc.nix b/nixos/modules/services/networking/croc.nix
> @@ -0,0 +1,78 @@
> [...]
> +          # sed -e ':loop; /^[^ ]/N; s/\n //; t loop' |
> +          # grep --color $(printf ' -e \\<%s\\>' $(cat croc.syscalls))
> +          "@default" "@basic-io" "@file-system" "@io-event" "@ipc" "@network-io" "@process" "@signal"
> +          "brk getrandom ioctl madvise mprotect sched_getaffinity sched_yield uname"
> +        ];
> +        SystemCallArchitectures = "native";
> +        SystemCallErrorNumber = "EPERM";
> +        UMask = "0077";

The `croc` process still runs as this unique `DynamicUser`.
