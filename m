From: "danielpza" <danielpza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: volta node installed version not working
Date: Sat, 12 Aug 2023 05:18:25 +0000
Message-ID: <242338.c1675708437@nixpkgs.nixlore.dev>
In-Reply-To: <242338@nixpkgs.nixlore.dev>
References: <242338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242338#issuecomment-1675708437
X-GitHub-Login: danielpza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added these 2 variables to the session environment with home manager:

```nix
    NIX_LD_LIBRARY_PATH =
      lib.makeLibraryPath (with pkgs; [ stdenv.cc.cc openssl ]);
    NIX_LD = lib.fileContents "${pkgs.stdenv.cc}/nix-support/dynamic-linker";
```

I'll try to find a source for this.
