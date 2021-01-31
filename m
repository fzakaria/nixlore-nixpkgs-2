From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package auctex fails to be fetched
Date: Sun, 31 Jan 2021 20:03:09 +0000
Message-ID: <110796.c770441791@nixpkgs.nixlore.dev>
In-Reply-To: <110796@nixpkgs.nixlore.dev>
References: <110796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110796#issuecomment-770441791
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Afaiu this bug is an instance of a general problem. Elpa does not maintain archives for older versions of packages. This means that as soon as a new version of a new package is uploaded on Elpa, it breaks nix builds, throwing away the idea of reproducible builds. This happens also when fetching org-mode, for example. Even more annoying, I cannot find any way to override the version in my config. As a workaround it seems that one can use the method described here to manually override the version: https://discourse.nixos.org/t/override-a-transitive-emacs-dependency/6700

```auctex.override
