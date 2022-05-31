From: "MatthiasBenaets" <MatthiasBenaets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new-lg4ff: init at 0.3.3
Date: Tue, 31 May 2022 10:12:08 +0000
Message-ID: <174956.rc885457365@nixpkgs.nixlore.dev>
In-Reply-To: <174956.rc884145957@nixpkgs.nixlore.dev>
References: <174956@nixpkgs.nixlore.dev> <174956.rc884145957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174956#discussion_r885457365
X-GitHub-Login: MatthiasBenaets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/new-lg4ff.nix b/nixos/modules/hardware/new-lg4ff.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +with lib;
> +
> +let
> +  cfg = config.hardware.new-lg4ff;
> +in {
> +  options.hardware.new-lg4ff = {
> +    enable = mkEnableOption "new-lg4ff";

I see, I guess it was just a misunderstanding. So I understand why it would be best practice to not activate unconditionally. I implemented it this way purely for user-friendliness so nothing needed to be enabled.
I guess it's indeed then better to just add a proper option with a correct description as you initially stated.
Without the module and adding it to systemPackages, it will build but of course not be an active kernel module, so users will still have to figure out what the name is (since it's not the same as the package). This is probably not ideal.
Hopefully, my latest commit is satisfactory.
