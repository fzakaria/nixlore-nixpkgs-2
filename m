From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haproxy: 2.7.2 -> 2.7.3
Date: Sun, 26 Feb 2023 19:38:16 +0000
Message-ID: <217902.rc1118140468@nixpkgs.nixlore.dev>
In-Reply-To: <217902.patch.43e79015bf52@nixpkgs.nixlore.dev>
References: <217902@nixpkgs.nixlore.dev> <217902.patch.43e79015bf52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217902#discussion_r1118140468
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/haproxy.nix b/nixos/tests/haproxy.nix
> @@ -31,6 +31,8 @@ import ./make-test-python.nix ({ pkgs, ...}: {
>            }];
>          };
>        };
> +      # Enabled by default by `services.httpd`, conflict with the minimal profile
> +      services.logrotate.enable = false;

How did that leak into the commit? Also no mention in the commit message.
