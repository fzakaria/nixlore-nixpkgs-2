From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kicad: add srcs parameter to allow configuring kicad versions
Date: Sun, 11 Oct 2020 07:35:50 +0000
Message-ID: <100066.rc502878548@nixpkgs.nixlore.dev>
In-Reply-To: <100066.rc502830590@nixpkgs.nixlore.dev>
References: <100066@nixpkgs.nixlore.dev> <100066.rc502830590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100066#discussion_r502878548
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -46,29 +49,22 @@ assert ngspiceSupport -> libngspice != null;
> [...]
> -  src = fetchFromGitLab (
> -    {
> -      group = "kicad";
> -      owner = "code";
> -      repo = "kicad";
> -    } // versionConfig.kicadVersion.src
> -  );
> +  version = kicadVersion;

[I said before](https://github.com/NixOS/nixpkgs/pull/100066#issuecomment-706604693) that this PR triggers a change in the inputs of `kicad-unstable`, and it shouldn't. I said it shouldn't because it's only a change in the way the derivations are evaluated, and not in the derivations themselves. But, this is an example of a _justified_ "change" in one of the dependencies that triggers a rebuild, but isn't much of a big deal (only a change in the value of `version` which affects it's `name`). Hence I take back my words that this PR shouldn't trigger rebuilds - so there's nothing for you to do around this.
