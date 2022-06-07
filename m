From: "ioplker" <ioplker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: textadept: Merge packages?
Date: Tue, 07 Jun 2022 02:11:09 +0000
Message-ID: <175768.c1148115431@nixpkgs.nixlore.dev>
In-Reply-To: <175768@nixpkgs.nixlore.dev>
References: <175768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175768#issuecomment-1148115431
X-GitHub-Login: ioplker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @patricksjackson!
So, I'm the one who wanted to try the beta :sweat_smile: 
Let me describe my point:
1. v10 and v11 are two major versions - they have [changes in the editor's API](https://orbitalquark.github.io/textadept/manual.html#migrating-from-textadept-10-to-11). So some plugins (and so on) from [v10 won't work in v11](https://github.com/orbitalquark/textadept/wiki#stuff-only-working-for-10x).
2. This was the first time I contributed to `nixpkgs` - and I still do not know when to migrate a package from one major version to the next. So, please, tell me more about this topic! :sweat_smile: 

I, personally, don't have any problems to use old versions like so:
```nix
let
  nixos_21_11_tarball =
    fetchTarball
      https://github.com/NixOS/nixpkgs/archive/nixos-21.11.tar.gz;
in
{
  nixpkgs.config = {
    packageOverrides = pkgs: {
      nixos_21_11 = import nixos_21_11_tarball {
        config = config.nixpkgs.config;
      };
    };
  };

  environment.systemPackages = with pkgs; [
    nixos_21_11.textadept11
    ...
```

---

As a sidenote: I've tried nixos-22.05 ~a week ago and it fails to build on Textadept. Something with QScintilla - does it builds for you, @patricksjackson?
