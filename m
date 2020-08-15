From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.hocker marked as broken
Date: Sat, 15 Aug 2020 18:42:02 +0000
Message-ID: <95517.c674434137@nixpkgs.nixlore.dev>
In-Reply-To: <95517@nixpkgs.nixlore.dev>
References: <95517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95517#issuecomment-674434137
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is pretty trivial to fix. `1.0.5` is a bit out-dated. But the `1.0.6` release of `hocker` builds without a problem with 
```nix
  hocker = overrideCabal super.hocker (
    old: {
      version = "1.0.6";
      src = pkgs.fetchFromGitHub {
        owner = "awakesecurity";
        repo = "hocker";
        rev = "fee4e37";
        sha256 = "11bsb08ilhl1bcjgx3sllm22y2gr7m5sircnm0ks502lzi9svwjv";
      };
      libraryHaskellDepends = old.libraryHaskellDepends ++ [ self.word8 ];
      broken = false;
    });
```
added to `pkgs/development/haskell-modules/configuration-common.nix`

While in theory we could do this in nixpkgs, it would be a very bad practice. The correct solution here is that `hocker` publishes a `1.0.6` to hackage. That would automatically fix the build in nixpkgs (besides from removing the broken flag.)

Opening in issue over there.
