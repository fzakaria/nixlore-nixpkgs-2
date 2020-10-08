From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texinfo: Depend on gettext on Darwin
Date: Thu, 08 Oct 2020 05:06:32 +0000
Message-ID: <97289.c705331901@nixpkgs.nixlore.dev>
In-Reply-To: <97289@nixpkgs.nixlore.dev>
References: <97289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97289#issuecomment-705331901
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

allegro was still using the 6.5, now nixpkgs is broken on staging:

```
error: while evaluating 'callPackageWith' at /home/jon/.cache/nixpkgs-review/pr-99983-1/nixpkgs/lib/customisation.nix:117:35, called from /home/jon/.cache/nixpkgs-review/pr-99983-1/nixpkgs/pkgs/top-level/all-packages.nix:11862:14:
while evaluating 'makeOverridable' at /home/jon/.cache/nixpkgs-review/pr-99983-1/nixpkgs/lib/customisation.nix:67:24, called from /home/jon/.cache/nixpkgs-review/pr-99983-1/nixpkgs/lib/customisation.nix:121:8:
anonymous function at /home/jon/.cache/nixpkgs-review/pr-99983-1/nixpkgs/pkgs/development/libraries/allegro/default.nix:1:1 called without required argument 'texinfo6_5', at /home/jon/.cache/nixpkgs-review/pr-99983-1/nixpkgs/lib/customisation.nix:69:16
```

if this is in staging-next, then it will have broken hydra
