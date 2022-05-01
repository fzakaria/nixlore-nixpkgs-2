From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some Nix packages installed on Guix System fail to launch with an error referencing `GLIBC_PRIVATE`
Date: Sun, 01 May 2022 11:05:36 +0000
Message-ID: <171050.c1114203740@nixpkgs.nixlore.dev>
In-Reply-To: <171050@nixpkgs.nixlore.dev>
References: <171050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171050#issuecomment-1114203740
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a work around is to either

- set LD_PRELOAD to nixpkgs' libc. Perhaps put it in your .profile. Which if youre managing with nix, you could set to `${glibc}/lib/libc.so.6` (https://github.com/NixOS/nixpkgs/issues/170897#issuecomment-1113386369)
- set LD_LIBRARY to nixpkgs' glibc. (https://discourse.nixos.org/t/could-we-robustly-protect-against-errors-version-glibc-2-33/18343)

(I have not tested either)
