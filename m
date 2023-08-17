From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [WIP] texlive: change TeX Live packages into attribute sets instead of lists
Date: Thu, 17 Aug 2023 20:39:03 +0000
Message-ID: <249803.c1682945021@nixpkgs.nixlore.dev>
In-Reply-To: <249803@nixpkgs.nixlore.dev>
References: <249803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249803#issuecomment-1682945021
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But how are you handling `lib.head`/`lib.elemAt <N>`?

Meaning like `lib.head texlive.oldStylePkg.pkgs`? Uhm, we can probably do that. I have already put a `texlive.newPkg.all` list which behaves almost like the usual `.all` – we can put a (sort of) alias `pkgs = all` that replicates the old `.pkgs`, including the appropriate `tlType`'s. As I have learned now, all gated behind `config.allowAliases`, to make sure Nixpkgs is on the new interface.
