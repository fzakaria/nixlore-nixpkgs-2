From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Mon, 14 Nov 2022 15:29:13 +0000
Message-ID: <199363.rc1021685602@nixpkgs.nixlore.dev>
In-Reply-To: <199363.patch.e19a89921ef9@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev> <199363.patch.e19a89921ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#discussion_r1021685602
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -294,16 +294,36 @@ in
> [...]
> +          options = {
> +            prefix = mkOption {
> +              type = types.path;
> +              description = lib.mdDoc "The prefix under which modules from this source are found.";
> +            };
> +            name = mkOption {
> +              type = with types; nullOr (strMatching "[a-zA-Z0-9._+-]+");
> +              default = null;

does it make sense to not specify a name for any of these? merely dropping the prefix might be misleading since it makes the first remaining path component look like an include path name. (and if names are mandatory this may as well be an attrsOf)
