From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookstack: init at 0.31.7, nixos/bookstack: init
Date: Wed, 20 Jan 2021 13:11:29 +0000
Message-ID: <109711.rc560948342@nixpkgs.nixlore.dev>
In-Reply-To: <109711.rc559904302@nixpkgs.nixlore.dev>
References: <109711@nixpkgs.nixlore.dev> <109711.rc559904302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109711#discussion_r560948342
X-GitHub-Login: aanderse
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

We can take inspiration from prior work in NixOS to solve this problem. If we look through the [nextcloud module](https://github.com/NixOS/nixpkgs/blob/nixos-20.09/nixos/modules/services/web-apps/nextcloud.nix#L32) we can see a great solution that is easy to adapt into *something* like this:
```
let
  artisan = pkgs.writeScriptBin "bookshelf" ''
    #! ${pkgs.runtimeShell}
    cd ${cfg.package}
    sudo=exec
    if [[ "$USER" != bookshelf ]]; then
      sudo='exec /run/wrappers/bin/sudo -u bookshelf'
    fi
    $sudo ${pkgs.php}/bin/php artisan $*
  '';
in
  environment.systemPackages = [ artisan ];
```

From here it looks like the sysadmin simply runs `bookshelf cache:clear` and good to go :+1: .
