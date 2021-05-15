From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bionic: use fetchzip for everything
Date: Sat, 15 May 2021 00:53:21 +0000
Message-ID: <123010.c841574286@nixpkgs.nixlore.dev>
In-Reply-To: <123010@nixpkgs.nixlore.dev>
References: <123010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123010#issuecomment-841574286
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesting, so maybe not only the archive hash is unstable, but its contents as well?

If you want to look into this:
```
cachix use pr123010
nix-store -r /nix/store/26axwvyslbxd4jvx7x4iyn1p2rm5q6gq-source
nix-store -r /nix/store/fcydcc3fzpvpi65l3b00ilqfxwkcy4h5-source
```
I think this might be because of the case-insensitive filesystem
