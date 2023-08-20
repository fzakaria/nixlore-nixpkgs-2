From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] texlive: create scope
Date: Sun, 20 Aug 2023 23:08:24 +0000
Message-ID: <250416.c1685420384@nixpkgs.nixlore.dev>
In-Reply-To: <250416@nixpkgs.nixlore.dev>
References: <250416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250416#issuecomment-1685420384
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main benefit of the the approach in #120578  -- making the whole texlive attrset a scope -- is that it allows overriding the binaries, which isn't really possible with this approach, where just the package set is a scope.

Having overridable binaries is kind of neccessary for adding texlive-2023 without ugly case distinctions, so we will probably have to make texlive a scope anyway (I'm open to other ideas though). I'm not sure whether also making the package set a scope adds anything in this case. One could already override the package set with something along the lines of  `texlive.overrideScope (self: super: { pkgs = super.pkgs // { hyperref = super.pkgs.hyperref.override { ... }; }; }).combined.scheme-full` while maintaining self-references correctly.  When pkgs is also a scope nested in the other scope, one would have to use `texlive.overrideScope (self: super { pkgs = super.pkgs.overrideScope' (pself: psuper: { hyperref = psuper.hyperref.override { ...}; }); }).combined.scheme-full` or `texlive.combine { inherit (texlive.pkgs.overrideScope' (pself: psuper: { hyperref = psuper.hyperref.override { ...}; });) scheme-full; }`.
