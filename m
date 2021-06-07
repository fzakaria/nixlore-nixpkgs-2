From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Papermc crashes due to an incompatible Java version
Date: Mon, 07 Jun 2021 21:26:28 +0000
Message-ID: <124772.c856273830@nixpkgs.nixlore.dev>
In-Reply-To: <124772@nixpkgs.nixlore.dev>
References: <124772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124772#issuecomment-856273830
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also get this. I think papermc starts supporting java 16 with build 668 (at least it seems to start working for me after that build), but the current build in nixpkgs is 488
https://github.com/NixOS/nixpkgs/blob/3b713893838758000ff03093cd43d6c66548ea98/pkgs/games/papermc/default.nix#L4
https://papermc.io/forums/t/java-16-mc-1-17-and-paper/5615

building the latest build (771) works for me.

the test you defined @SCOTT-HAMILTON doesn't wait long enough to actually start the server
```nix
let
  nixpkgs = builtins.fetchTarball {
    url = "http://github.com/NixOS/nixpkgs/archive/540dccb2aeaffa9dc69bfdc41c55abd7ccc6baa3.tar.gz";
    sha256 = "1j58m811w7xxjncf36hqcjqsfj979hkfcwx9wcrm3g3zbayavapg";
  };
in
  import "${nixpkgs}/nixos/tests/make-test-python.nix" ({ pkgs, ...}: {
    system = "x86_64-linux";
    nodes.machine = { nodes, config, pkgs, ... }:
    {
      virtualisation.memorySize = 4092;
      services.minecraft-server = {
        enable = true;
        eula = true;
        package = pkgs.papermc;
      };
    };
    testScript = ''
      start_all()
      machine.wait_for_unit("minecraft-server")
      machine.wait_until_succeeds("sleep 30") # kinda arbitrary, not sure how to do this more elegantly?
      print("\n\n\n\n\n\n")
      machine.succeed("systemctl status minecraft-server 1>&2")
      print("\n\n\n\n\n\n")
    '';
})
```
Which I think you need to run with `--option build-use-sandbox false` since it requires networking to download the vanilla minecraft jar it will then patch.
Now the test fails as expected complaining about the java version.

But if you overwrite the papermc package with:
```nix
{
# ...
package = let
  mcVersion = "1.16.5";
  buildNum = "771";
  jar = pkgs.fetchurl {
    url = "https://papermc.io/api/v1/paper/${mcVersion}/${buildNum}/download";
    sha256 = "1lmlfhigbzbkgzfq6knglka0ccf4i32ch25gkny0c5fllmsnm08l";
  };
in pkgs.papermc.overrideAttrs (old: {
  version = "${mcVersion}r${buildNum}";
  installPhase = ''
    install -Dm444 ${jar} $out/share/papermc/papermc.jar
    install -Dm555 -t $out/bin minecraft-server
  '';
});
}
```
the test will succeed.
(btw is there a smarter way to overwrite these variables?)

**Metadata:**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.37, NixOS, 21.05.740.aa576357673 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.05.740.aa576357673, nixos-unstable-21.11pre293089.1c2986bbb80"`
 - channels(kaine): `"home-manager-20.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
