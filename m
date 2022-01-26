From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: use structural settings
Date: Wed, 26 Jan 2022 13:20:01 +0000
Message-ID: <139075.rc792626757@nixpkgs.nixlore.dev>
In-Reply-To: <139075.patch.4a9d9928dc01@nixpkgs.nixlore.dev>
References: <139075@nixpkgs.nixlore.dev> <139075.patch.4a9d9928dc01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139075#discussion_r792626757
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -579,44 +671,49 @@ in
> [...]
> -          (builtins.concatStringsSep "\n      "
> -            (builtins.map (m: m.hostName)
> -              (builtins.filter (badMachine) cfg.buildMachines)));
> +          (concatStringsSep "\n      "
> +            (map (m: m.hostName)
> +              (filter (badMachine) cfg.buildMachines)));
>          }
>        ];

This would benefit from a second attempt at submodule assertions, https://github.com/NixOS/nixpkgs/pull/97023#issuecomment-999639778, both in code complexity and error message quality.
(off-topic)
