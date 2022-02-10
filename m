From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker fails due to storage driver (ZFS with Zen Kernel)
Date: Thu, 10 Feb 2022 13:00:31 +0000
Message-ID: <158459.c1034894007@nixpkgs.nixlore.dev>
In-Reply-To: <158459@nixpkgs.nixlore.dev>
References: <158459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158459#issuecomment-1034894007
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unable to reproduce. ZFS dataset set up on `/var/lib/docker` and Docker picks it up on its own without setting storage driver manually (surprisingly).

```shell
$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.0, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `""`
 - channels(mark): `"nixpkgs-22.05pre336446.fe3e7ef66c3"`
 - nixpkgs: `/home/mark/.nix-defexpr/channels/nixpkgs`
 ```
