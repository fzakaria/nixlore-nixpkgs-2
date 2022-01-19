From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/options: Add mkPackageOption
Date: Wed, 19 Jan 2022 17:38:01 +0000
Message-ID: <155669.rc787990223@nixpkgs.nixlore.dev>
In-Reply-To: <155669.rc787934617@nixpkgs.nixlore.dev>
References: <155669@nixpkgs.nixlore.dev> <155669.rc787934617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155669#discussion_r787990223
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -99,6 +99,20 @@ rec {
> [...]
> +       mkPackageOption { name = "foo"; default = pkgs.hello; }
> +       => { _type = "option"; default = «derivation /nix/store/3r2vg51hlxj3cx5vscp0vkv60bqxkaq0-hello-2.10.drv»; description = "The foo package to use."; example = «derivation /nix/store/3r2vg51hlxj3cx5vscp0vkv60bqxkaq0-hello-2.10.drv»; type = { ... }; }
> +     */
> +  mkPackageOption = { name, default, example ? default }:
> +    mkOption {
> +      type = lib.types.package;
> +      description = "The ${name} package to use.";
> +      inherit default example;

I’ve made a new version, haven’t tested it though, since nixpkgs is so big and I don’t have a local copy (downloading ATM)
