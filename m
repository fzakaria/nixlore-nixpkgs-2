From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.debugpy: 1.6.7.post1 -> 1.8.0
Date: Mon, 18 Sep 2023 16:32:26 +0000
Message-ID: <255379.c1723905852@nixpkgs.nixlore.dev>
In-Reply-To: <255379@nixpkgs.nixlore.dev>
References: <255379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255379#issuecomment-1723905852
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing, that is maybe unrelated to this PR and should be an issue but: I'm pretty sure a few days ago I could install debugpy like this:
```nix
environment.systemPackages = with pkgs; [
  python3
  python310Packages.debugpy
];
```
and run it with `python -m debugpy`. But this doesn't work now: `/home/user/.nix-profile/bin/python: No module named debugpy`.

Currently I can use debugpy like this, but putting every python package in the same file is inconvenient:
```
environment.systemPackages = with pkgs; [
  (python311.withPackages(ps: with ps; [ debugpy ]))
];
```
