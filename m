From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fastnetmon-advanced: init
Date: Mon, 23 Oct 2023 17:07:28 +0000
Message-ID: <231065.rc1368997258@nixpkgs.nixlore.dev>
In-Reply-To: <231065.rc1368992665@nixpkgs.nixlore.dev>
References: <231065@nixpkgs.nixlore.dev> <231065.rc1368992665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231065#discussion_r1368997258
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fastnetmon-advanced.nix b/nixos/modules/services/networking/fastnetmon-advanced.nix
> @@ -0,0 +1,193 @@
> [...]
> +            var verb = action.lookup("verb");
> +            if (verb == "start" || verb == "stop" || verb == "restart") {
> +              return polkit.Result.YES;
> +            }
> +          }
> +        }
> +      });
> +    '';

It's `type = types.lines;`, which gets merged by concatenating all definitions with the same priority
