From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/croc: init
Date: Wed, 22 Jul 2020 20:11:02 +0000
Message-ID: <93629.rc459054351@nixpkgs.nixlore.dev>
In-Reply-To: <93629.patch.be6463cd9d7b@nixpkgs.nixlore.dev>
References: <93629@nixpkgs.nixlore.dev> <93629.patch.be6463cd9d7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93629#discussion_r459054351
X-GitHub-Login: aanderse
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

If you have `DynamicUser` without `StateDirecto ery`, `CacheDirectory`, or `LogsDirectory` set does this actually mean anything?
