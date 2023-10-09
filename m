From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-lock-handler: init with corresponding package at 2.4.2
Date: Mon, 09 Oct 2023 18:01:39 +0000
Message-ID: <259196.rc1350631124@nixpkgs.nixlore.dev>
In-Reply-To: <259196.rc1350555114@nixpkgs.nixlore.dev>
References: <259196@nixpkgs.nixlore.dev> <259196.rc1350555114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259196#discussion_r1350631124
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/systemd-lock-handler/default.nix b/nixos/modules/services/system/systemd-lock-handler/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +          ExecStart = getExe cfg.package;
> +          Type = "notify";
> +          Restart = "on-failure";
> +          RestartSec = "10s";
> +        };
> +      };
> +
> +      targets = {

The target names are [hardcoded upstream](https://git.sr.ht/~whynothugo/systemd-lock-handler/tree/main/item/main.go#L148-155).

We could patch, but I don’t think using these generic names is a problem necessarily. I don’t know of any conflicts at user unit level.
