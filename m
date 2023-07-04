From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lvm: toggle initrd enable option independently of main options
Date: Tue, 04 Jul 2023 20:22:21 +0000
Message-ID: <240600.c1620702731@nixpkgs.nixlore.dev>
In-Reply-To: <240600@nixpkgs.nixlore.dev>
References: <240600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240600#issuecomment-1620702731
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the parts of `tasks/lvm.nix` that are for initrd shouldn't be in the `mkIf cfg.enable` block? Maybe they should have their own `mkIf config.boot.initrd.services.lvm.enable` block? Or at least there should probably be a warning that enabling stage 1 but not stage 2 doesn't work.
