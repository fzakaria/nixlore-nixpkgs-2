From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos 23.05 builds but won't boot
Date: Fri, 11 Aug 2023 18:49:40 +0000
Message-ID: <248293.c1675221629@nixpkgs.nixlore.dev>
In-Reply-To: <248293@nixpkgs.nixlore.dev>
References: <248293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248293#issuecomment-1675221629
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wriver4 Please use github markdown formatting to put code and logs into code block formatting.

All those `fileSystems` entries with `/var/lib/lxcfs` or `/var/lib/lxd` in the path are definitely not supposed to be there. I strongly suspect my hypothesis is right, and you regenerated `hardware-configuration.nix` after enabling those things, which caused it to add `fileSystems` that shouldn't be there. This is a rather unfortunate quirk of things like this that make a bunch of extra mount points.
