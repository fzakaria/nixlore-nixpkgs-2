From: "malteneuss" <malteneuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prisma 3.12.0 is broken
Date: Wed, 27 Apr 2022 22:19:45 +0000
Message-ID: <170550.c1111536447@nixpkgs.nixlore.dev>
In-Reply-To: <170550@nixpkgs.nixlore.dev>
References: <170550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170550#issuecomment-1111536447
X-GitHub-Login: malteneuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superherointj I had seen that troubleshooting list, but it's supposed to help when the prisma binaries are running (at least `prisma --version`.

I was able to pin point the issue to direnv. When running with direnv and `use flake` in `.envrc` i get the previously mentioned error with nodejs:
```bash
$ node -v
/nix/store/dkarbgfm9nwadqk2nycrg6g4gnzirk2f-nodejs-14.19.1/bin/node: /nix/store/lh6d4lflcz4l62xzjv21mniixjfkgv66-gcc-10.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.29' not found (required by /nix/store/dkarbgfm9nwadqk2nycrg6g4gnzirk2f-nodejs-14.19.1/bin/node)
```
but when disabling direnv with `direnv deny` and loading the flake manually with `nix develop` it works:
```bash
$ node -v
v16.15.0
```
Something about direnv is not working here on my machine. Is that working for you? (gladly i'm able to run prisma now)
