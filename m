From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocl-icd: fix ICD vendor path for NixOS
Date: Tue, 09 Nov 2021 20:34:04 +0000
Message-ID: <145150.c964520228@nixpkgs.nixlore.dev>
In-Reply-To: <145150@nixpkgs.nixlore.dev>
References: <145150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145150#issuecomment-964520228
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You shouldn't need to rebuild your system, I think the problem is just with the ICD loader so you just need to build clinfo with this change. I.e. check out this PR's nixpkgs commit, do `nix-build -A clinfo && ./result/bin/clinfo`. That should pick up the system .icd files.

I think the reason it didn't work the way you tested, is that your nix-shell command used your ordinary channels so the clinfo you ran didn't include this change.
