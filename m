From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/regreet: init
Date: Mon, 13 Mar 2023 22:15:56 +0000
Message-ID: <221075.rc1134670523@nixpkgs.nixlore.dev>
In-Reply-To: <221075.patch.692c28ec10f0@nixpkgs.nixlore.dev>
References: <221075@nixpkgs.nixlore.dev> <221075.patch.692c28ec10f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221075#discussion_r1134670523
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
> @@ -0,0 +1,50 @@
> [...]
> +{
> +  options.programs.regreet = {
> +    enable = lib.mkEnableOption (lib.mdDoc "ReGreet, a greetd greeter");
> +
> +    package = lib.mkPackageOptionMD pkgs "regreet" { };
> +
> +    settings = lib.mkOption {
> +      inherit (settingsType) type;

Just a nitpick: I don't like the way this reads: `type (dot) type`. I would prefer `format (dot) type`. Indeed, I see many other modules using `settingsFormat` or `tomlFormat`, I personally would choose `tomlFormat` but I believe this is less common (and more unconventional) than the former.
