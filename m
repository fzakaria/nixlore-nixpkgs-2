From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ponyc: update 0.38.1
Date: Sun, 27 Sep 2020 04:30:52 +0000
Message-ID: <98598.c699583872@nixpkgs.nixlore.dev>
In-Reply-To: <98598@nixpkgs.nixlore.dev>
References: <98598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98598#issuecomment-699583872
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having problems with the substituteAll suggestion - getting

```
[red@evil:~/projects]$ nix-shell -I nixpkgs=nixpkgs -p ponyc
error: syntax error, unexpected '{', expecting '.' or '=', at /home/red/projects/nixpkgs/pkgs/development/compilers/ponyc/default.nix:38:17
(use '--show-trace' to show detailed location information)
```

Line 38: is the first line in:
```
  substituteAll {
    src = ./make-safe-for-sandbox.patch;
    googletest = fetchurl {
      url = https://github.com/google/googletest/archive/release-1.8.1.tar.gz;
      sha256 = "17147961i01fl099ygxjx4asvjanwdd446nwbq9v8156h98zxwcv";
      name = "release-1.8.1.tar.gz";
    };
  };
```

I guess I don't know where it should go?
