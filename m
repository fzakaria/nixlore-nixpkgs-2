From: "eonpatapon" <eonpatapon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wordpress: Drop old deprecated interface
Date: Mon, 17 Jan 2022 08:08:23 +0000
Message-ID: <152674.rc785718616@nixpkgs.nixlore.dev>
In-Reply-To: <152674.patch.bc700b12075c@nixpkgs.nixlore.dev>
References: <152674@nixpkgs.nixlore.dev> <152674.patch.bc700b12075c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152674#discussion_r785718616
X-GitHub-Login: eonpatapon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -268,10 +262,7 @@ in
>    options = {
>      services.wordpress = mkOption {
>        type = types.submodule {

I think the submodule is not needed anymore, I had to use it for `freeformType`, but it's not needed anymore.

We just need:

 ```nix
services.wordpress = {
  sites = mkOption { ... };
  webserver = mkOption { ... };
};
