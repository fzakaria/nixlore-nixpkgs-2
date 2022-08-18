From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/virtualisation/linode-image: init
Date: Thu, 18 Aug 2022 21:43:49 +0000
Message-ID: <155426.rc949627684@nixpkgs.nixlore.dev>
In-Reply-To: <155426.rc949539118@nixpkgs.nixlore.dev>
References: <155426@nixpkgs.nixlore.dev> <155426.rc949539118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155426#discussion_r949627684
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/linode-image.nix b/nixos/modules/virtualisation/linode-image.nix
> @@ -0,0 +1,62 @@
> [...]
> +  '';
> +in
> +{
> +  imports = [ ./linode-config.nix ];
> +
> +  options = {
> +    virtualisation.linodeImage.diskSize = mkOption {
> +      type = with types; either (enum (singleton "auto")) int;

Think I found something analogous with `types.ints.positive`. Testing that that works first before committing this time.
