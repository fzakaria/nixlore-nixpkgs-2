From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/virtualisation/linode-image: init
Date: Thu, 18 Aug 2022 21:30:49 +0000
Message-ID: <155426.rc949619499@nixpkgs.nixlore.dev>
In-Reply-To: <155426.rc949539118@nixpkgs.nixlore.dev>
References: <155426@nixpkgs.nixlore.dev> <155426.rc949539118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155426#discussion_r949619499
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

Hmm, was about to say I jumped the gun when fixing this before testing. Didn't think to until after, so I'll be doing it now. Looks like it doesn't recognize this as a valid unit.
![image](https://user-images.githubusercontent.com/17628961/185498463-db031bf8-5796-40f0-ada0-79580437ef4c.png)

Is this a type defined by nixpkgs? Might need a `lib.` proceeding it.
