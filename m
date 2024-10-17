From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Repackage node2nix generated packages using buildNpmPackage
Date: Thu, 17 Oct 2024 07:19:12 +0000
Message-ID: <229475.c2418756203@nixpkgs.nixlore.dev>
In-Reply-To: <229475@nixpkgs.nixlore.dev>
References: <229475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229475#issuecomment-2418756203
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To repackage `thelounge` plugins, we will need to reimplement the `theLoungePlugins` attrset:
> 
> https://github.com/NixOS/nixpkgs/blob/02289590e9ff14e8e3aebeedd54eddccebef61bc/pkgs/top-level/all-packages.nix#L12798-L12806

I think it should be implemented as two separate attrsets. one called `theLoungePlugins` and one called `theLoungeThemes`. the previous one seemed to be `theLoungePlugins.plugins` and `theLoungePlugins.themes`, which feels very clunky. Perhaps just 2 separate folders in thelounge's package folder with nix files for each? should be the simplest solution, hell if they all use the same build system, could we do a common.nix approach?
