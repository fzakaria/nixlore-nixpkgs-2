From: "matt-bartels" <matt-bartels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `allowUnfreePredicate` is not respected with the `burpsuite` package
Date: Wed, 03 Jul 2024 02:12:05 +0000
Message-ID: <238466.c2204909183@nixpkgs.nixlore.dev>
In-Reply-To: <238466@nixpkgs.nixlore.dev>
References: <238466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238466#issuecomment-2204909183
X-GitHub-Login: matt-bartels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this issue today when I switched my home desktop from nixos-24.05 to nixos-unstable.  I needed to add "aspell-dict-en-science" to the allowUnfreePredicate, so I did so in my configuration.nix.  This caused my steampowered.nix's allowUnfreePredicate to break.  They don't merge properly, but I know that module options do...

unfree.nix = ''
/* unfree.nix
nixpkgs.config.allowUnfreePredicate breaks if you attempt to use it in multiple configs
Guess I'll make a module that merges them?
*/
{config, lib, pkgs, utils, ... }:
{
  config.nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) config.unfree.allow;
  options.unfree = with lib; {
    allow = mkOption {
      type = types.listOf types.str;
      default = [ ];
      example = [ "aspell-dict-en-science" "steam" ];
    description = mdDoc ''
      Declaring "nixpkgs.config.allowUnfreePredicate" in multiple files is broken.
      Use "unfree.allow" instead, and this module collects them so they'll work.
    '';
    };
  };
}
''

So now in my configuration.nix I have ./unfree.nix in imports, and 'unfree.allow=["aspell-dict-en-science"];'.
I can also have unfree.allow assignments in other modules I've included from configuration.nix, and they merge as expected.
