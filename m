From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request: fetchZip: repack option to recompress the output
Date: Thu, 21 Sep 2023 14:58:55 +0000
Message-ID: <255657.c1729759128@nixpkgs.nixlore.dev>
In-Reply-To: <255657@nixpkgs.nixlore.dev>
References: <255657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255657#issuecomment-1729759128
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure. GZip header has file name and timestamp which are non-deterministic for our use case, but whether `tar` sets them, I don't know.

Run

```
drv=$(nix-instantiate -A package.src)
nix-store --realize --cores 0 $drv
nix-store --realize --cores 0 --check $drv
```

for your package to check for determinism first.

If it does not work you could do `tar --to-stdout --sort=name ... | gzip -n --best > output.tar.gz` instead.
