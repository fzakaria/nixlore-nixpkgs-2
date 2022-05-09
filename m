From: "robx" <robx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Matrix entry from manual does not work due to nginx' add_header restrictions
Date: Mon, 09 May 2022 13:51:42 +0000
Message-ID: <128506.c1121130614@nixpkgs.nixlore.dev>
In-Reply-To: <128506@nixpkgs.nixlore.dev>
References: <128506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128506#issuecomment-1121130614
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into a related issue. It would be good if the nginx module allowed overriding the `gixy` check in some straightforward way. (Incidentally, it's a bit confusing that `writeNginxConfig` also runs a linter over it -- wouldbe nicer if that were a separate `checkNginxConfig` call.)

Anyway, my hacky work-around (in a flake-based nixos config):

```
  outputs = {
    self,
    nixpkgs,
  }: let
    system = "x86_64-linux";
    rawpkgs = import nixpkgs {inherit system;};
    pkgs =
      rawpkgs
      // {
        writers.writeNginxConfig = name: text:
          rawpkgs.runCommandLocal name {
            inherit text;
            passAsFile = ["text"];
            nativeBuildInputs = [pkgs.gixy];
          }
          ''
            awk -f ${rawpkgs.writers.awkFormatNginx} "$textPath" | sed '/^\s*$/d' > $out
            gixy --skips host_spoofing $out
          '';
      });
  in {
    nixosConfigurations.myhost = nixpkgs.lib.nixosSystem {
      inherit system pkgs;
      modules = [
      ...
```

This patches the `writeNginxConfig` function to call `gixy` while skipping a particular test.
