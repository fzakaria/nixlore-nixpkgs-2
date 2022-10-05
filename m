From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cc-wrapper: generating compile_commands.json using cc-wrapper
Date: Wed, 05 Oct 2022 17:56:11 +0000
Message-ID: <192694.rc988195826@nixpkgs.nixlore.dev>
In-Reply-To: <192694.rc982161023@nixpkgs.nixlore.dev>
References: <192694@nixpkgs.nixlore.dev> <192694.rc982161023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192694#discussion_r988195826
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mini-compile-commands/default.nix b/pkgs/development/tools/mini-compile-commands/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +        license = licenses.gpl3;
> +        maintainers = with maintainers; [ danielbarter ];
> +        platforms = platforms.linux;
> +      };
> +
> +
> +    };
> +}

actually this did break a few things + indentation was weird. There are two attributes here: wrap and package. python needs to be set as an attribute of package so that it gets substituted correctly in `mini-compile-commands`. Have reverted some parts
