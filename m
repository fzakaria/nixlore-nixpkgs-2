From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flarum, nixos/flarum: init at 0.1.0-beta.13
Date: Thu, 03 Sep 2020 00:19:59 +0000
Message-ID: <96869.rc482613392@nixpkgs.nixlore.dev>
In-Reply-To: <96869.rc480606313@nixpkgs.nixlore.dev>
References: <96869@nixpkgs.nixlore.dev> <96869.rc480606313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96869#discussion_r482613392
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/flarum.nix b/nixos/modules/services/web-apps/flarum.nix
> @@ -0,0 +1,95 @@
> [...]
> +      domain = mkOption {
> +        type = types.str;
> +        default = "localhost";
> +        example = "forum.example.com";
> +        description = "Domain to serve on.";
> +      };
> +
> +      installPath = mkOption {

After reviewing upstream documentation and code I think you can patch this to work with the nix store. Comments in source code even mention this. See [here](https://github.com/flarum/flarum/blob/0ef4318913df417d3dde5024a085b7f2c3f7804d/public/index.php#L10) and [here](https://github.com/flarum/flarum/blob/0ef4318913df417d3dde5024a085b7f2c3f7804d/site.php#L46).
