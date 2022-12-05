From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib: add /home to pathsNeededForBoot
Date: Mon, 05 Dec 2022 14:53:25 +0000
Message-ID: <203768.c1337519469@nixpkgs.nixlore.dev>
In-Reply-To: <203768@nixpkgs.nixlore.dev>
References: <203768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203768#issuecomment-1337519469
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mightyiam They do not. For instance, `/nix/store` is needed for boot, but your store is likely many gigabytes, while your initrd is only a dozen or so megabytes. `pathsNeededForBoot` is just the list of file systems that have to be *mounted* in initrd. They'll still be on their respective storage systems, not in the initrd.
