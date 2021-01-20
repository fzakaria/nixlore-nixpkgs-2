From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookstack: init at 0.31.7, nixos/bookstack: init
Date: Wed, 20 Jan 2021 12:58:33 +0000
Message-ID: <109711.rc560940169@nixpkgs.nixlore.dev>
In-Reply-To: <109711.rc559904302@nixpkgs.nixlore.dev>
References: <109711@nixpkgs.nixlore.dev> <109711.rc559904302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109711#discussion_r560940169
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/bookstack/default.nix b/pkgs/servers/web-apps/bookstack/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +let
> +  package = (import ./composition.nix {
> +    inherit pkgs system;
> +    noDev = true; # Disable development dependencies
> +  }).overrideAttrs (attrs : {
> +    installPhase = attrs.installPhase + ''
> +      rm -R $out/storage $out/public/uploads

I guess one would have to set `users.users.bookstack.shell` to `pkgs.bash` or something and then cd into the bookstack dir in the nix-store and run them. I don't really see another way...

Edit: Maybe we could include a bash script into the package itself which you could use like this: 
```
bookstack-artisan $COMMAND
```
which would then cd into the directory and call 
```
${pkgs.php}/bin/php artisan $WHATEVER
```
as the bookstack user. Don't know if that is a good idea, though.
