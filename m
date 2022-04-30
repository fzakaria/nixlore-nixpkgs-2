From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scons: 4.1.0 -> 4.3.0
Date: Sat, 30 Apr 2022 14:37:32 +0000
Message-ID: <163183.c1113999183@nixpkgs.nixlore.dev>
In-Reply-To: <163183@nixpkgs.nixlore.dev>
References: <163183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163183#issuecomment-1113999183
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the above patch, SCons tools are not found (since they don't exist in the standard Linux FHS locations). To rectify, either a line like above needs to be added to a default tool or to the SConstruct file itself.

SCons has a rationale for checking specific locations (vs. just using PATH). In particular this is to aid in making additional tools use more explicit (and aid reproducibility). However, in the NixOS case (and possibly Nix in general, depending on a users use-case), this is unnecessary (and in fact a wrong assumption) as we choose what we want available (via nix-shell/nix-env/configuration.nix/etc.) in our shells and accessible under PATH.
