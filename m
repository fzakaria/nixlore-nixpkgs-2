From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.pkgs.aws-sam-cli not longer installs via nixpkgs unstable
Date: Mon, 29 Jun 2020 07:30:15 +0000
Message-ID: <91132.c650984614@nixpkgs.nixlore.dev>
In-Reply-To: <91132@nixpkgs.nixlore.dev>
References: <91132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91132#issuecomment-650984614
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Umm, seems the package was more broken than just our boto packages being incompatible with each other.

On latest master, `aws-sam-cli`  complains about `tomlkit` being too new (we have 0.6.0, while `aws-sam-cli` wants `~=0.5.8`.

I propose bumping `aws-sam-cli` to their latest release ([0.53.0](https://github.com/awslabs/aws-sam-cli/releases/tag/v0.53.0)) - we should do anyway, but maybe their version requirements are more compatible with what we have in nixpkgs.

You could also patch their upper bounds to include the versions we ship (if they'r compatible, like we did in `pkgs/development/tools/aws-sam-cli/default.nix:L68`), or add more `aws-sam-cli`-specific packages (like we did in L9).

But this is not a generic boto breakage anymore - so you might want to poke the `aws-sam-cli` maintainers @andreabedini and @lo1tuma - or try it by yourself and file a PR :-)
