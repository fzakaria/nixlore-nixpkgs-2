From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Sat, 29 May 2021 16:44:58 +0000
Message-ID: <124055.rc641959100@nixpkgs.nixlore.dev>
In-Reply-To: <124055.rc637468094@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.rc637468094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r641959100
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -0,0 +1,270 @@
> [...]
> +            ''} plausible-setup";
> +            ExecStart = "@${pkgs.writeShellScript "plausible" ''
> +              ${envSecrets}
> +              plausible start
> +            ''} plausible";
> +          };
> +        };
> +      }

Hmm even if the environment is correctly set up, `plausible remote` complains about a missing HOME dir even though it's set (checked by looking at `/proc/pid/environ`)... will take a look at this later.
