From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Sun, 31 Jan 2021 02:02:53 +0000
Message-ID: <109393.rc567351191@nixpkgs.nixlore.dev>
In-Reply-To: <109393.rc567301581@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.rc567301581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r567351191
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bee.nix b/nixos/modules/services/networking/bee.nix
> @@ -55,12 +60,14 @@ in {
>  
>      warnings = optional (! config.services.bee-clef.enable) "The bee service requires an external signer. Consider setting `config.services.bee-clef.enable` = true";
>  
> +    # TODO these are supposed to be defaults, but they conflicts with stuff that is set in the user's config.
>      services.bee.settings = {

You want something like this:
```
services.bee.settings = {
  data-dir = "/var/lib/bee"; # user can overwrite with services.bee.settings.data-dir = lib.mkForce "/custom/dir";
  password-file = lib.mkDefault "/var/lib/bee/password"; # user can overwrite with services.bee.settings.password-file = "/custom/dir/password";
  # etc...
};
```
