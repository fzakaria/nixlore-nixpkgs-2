From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `BUILD FAILED: Component #:SB-CGA not found, required by #<SYSTEM "nsb-cga">` issue while trying to use `sbclPackages.ncurses-clone-for-lem`
Date: Wed, 09 Aug 2023 05:27:45 +0000
Message-ID: <248034.c1670698084@nixpkgs.nixlore.dev>
In-Reply-To: <248034@nixpkgs.nixlore.dev>
References: <248034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248034#issuecomment-1670698084
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Uthar thanks for looking into this issue. I really don't have prior experience with any of the Lisp-likes, so I'm not really sure what's happening in the link you've shared above.

Initially, I thought that something was wrong with [`imported.nix`](https://raw.githubusercontent.com/NixOS/nixpkgs/0e814ccf803dfc08e5e270b502bf386fa5884bb8/pkgs/development/lisp-modules/imported.nix), as it did not have `sb-cga` as `lispLib` for `nsb-cga`:
```nix
  nsb-cga = (build-asdf-system {
    pname = "nsb-cga";
    version = "20200427-git";
    asds = [ "nsb-cga" ];
    src = (createAsd {
      url = "http://beta.quicklisp.org/archive/sucle/2020-04-27/sucle-20200427-git.tgz";
      sha256 = "033akkn9zxc6qdgycgxgybx3v23638245xrx29x2cbwnvg3i1q34";
      system = "nsb-cga";
      asd = "nsb-cga";
    });
    systems = [ "nsb-cga" ];
    lispLibs = [ (getAttr "cl-reexport" self) ];    # sb-cga missing?
    meta = {
      hydraPlatforms = [  ];
    };
  });
```
But since it was an auto-generated file, I was not sure how to proceed further.

Pinging @Sasanidas.
