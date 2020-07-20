From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MythTV: 30.0 -> 31.0
Date: Mon, 20 Jul 2020 19:23:00 +0000
Message-ID: <93486.c661285846@nixpkgs.nixlore.dev>
In-Reply-To: <93486@nixpkgs.nixlore.dev>
References: <93486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93486#issuecomment-661285846
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 93486"`and got the following issues
```
error: while evaluating 'callPackageWith' at /home/daniel/.cache/nixpkgs-review/pr-93486/nixpkgs/lib/customisation.nix:117:35, called from /home/daniel/.cache/nixpkgs-review/pr-93486/nixpkgs/pkgs/top-level/all-packages.nix:21592:12:
while evaluating 'makeOverridable' at /home/daniel/.cache/nixpkgs-review/pr-93486/nixpkgs/lib/customisation.nix:67:24, called from /home/daniel/.cache/nixpkgs-review/pr-93486/nixpkgs/lib/customisation.nix:121:8:
anonymous function at /home/daniel/.cache/nixpkgs-review/pr-93486/nixpkgs/pkgs/applications/video/mythtv/default.nix:1:1 called without required argument 'libXNVCtrl', at /home/daniel/.cache/nixpkgs-review/pr-93486/nixpkgs/lib/customisation.nix:69:16
```

Check around the dependency 'libXNVCtrl' and see if it is needed.. then try to build locally with:
`nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
