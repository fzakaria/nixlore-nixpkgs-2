From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haproxy: 2.7.2 -> 2.7.3
Date: Mon, 27 Feb 2023 16:49:29 +0000
Message-ID: <217902.rc1119015955@nixpkgs.nixlore.dev>
In-Reply-To: <217902.rc1118140468@nixpkgs.nixlore.dev>
References: <217902@nixpkgs.nixlore.dev> <217902.rc1118140468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217902#discussion_r1119015955
X-GitHub-Login: LeSuisse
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

It's not a leak, the test is currently failing because it imports `nixos/profiles/minimal` which set `services.logrotate.enable` to false while `services.httpd.enable = true` while set it to true.

That being said, it should have been split in a dedicated commit with an explanation. I will do that and instead of trying to explicitly set  `services.logrotate.enable` I will remove the usage of `nixos/profiles/minimal` to be consistent with the majority of NixOS tests.
