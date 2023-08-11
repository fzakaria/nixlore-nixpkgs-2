From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/virtualisation.docker: Do not assert 32 bit libraries available on ARM
Date: Fri, 11 Aug 2023 08:32:57 +0000
Message-ID: <246179.c1674388915@nixpkgs.nixlore.dev>
In-Reply-To: <246179@nixpkgs.nixlore.dev>
References: <246179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246179#issuecomment-1674388915
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops.  I see no reason to base such a change against `staging` branch, but (I forgot to check that) there are still extra commits in the history as pushed now, so just retargeting the PR won't work.

Anyway, the `or` that was there is probably still needed.  It's not boolean operator; it supplies default when an attribute isn't defined.  I'd maybe write such a condition as
```nix
cfg.enableNvidia && pkgs.stdenv.isx86_64 -> config.hardware.opengl.driSupport32Bit or false;
```
but that's more or less a detail.  More importantly, I don't know basis for this particular assertion...
