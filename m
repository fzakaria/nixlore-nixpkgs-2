From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No way to customize manim's LaTeX package
Date: Thu, 04 Jan 2024 17:45:24 +0000
Message-ID: <249566.c1877515038@nixpkgs.nixlore.dev>
In-Reply-To: <249566@nixpkgs.nixlore.dev>
References: <249566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249566#issuecomment-1877515038
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be easier since 23.11: you can override manim's `texliveInfraOnly` attribute to include more packages, for instance
```nix
manim.overrideAttrs { texliveInfraOnly = texliveInfraOnly.withPackages (ps: [ ps.mathtools ]); }
```
If that's enough for what you need @tobiasBora please close the issue.

I think the better alternative is to remove texlive from the wrapper altogether, but that's something that requires discussion with the maintainers and it would be a breaking change for some people.
