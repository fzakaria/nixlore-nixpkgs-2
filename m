From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP]: initrd: Use systemd
Date: Mon, 30 Aug 2021 00:42:18 +0000
Message-ID: <120015.c907917103@nixpkgs.nixlore.dev>
In-Reply-To: <120015@nixpkgs.nixlore.dev>
References: <120015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120015#issuecomment-907917103
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be too aggressive to factor out all the parts of `nixos/modules/system/boot/systemd.nix` that are relevant to both initrd and stage 2 into a separate file? Because certainly not all of it is relevant, and dotting the whole `systemd.nix` file with mkIfs depending on if we're evaluating initrd or stage 2 options seems confusing and error prone.
