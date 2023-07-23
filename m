From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When using systemd in initrd, journald's configuration is not respected
Date: Sun, 23 Jul 2023 17:44:17 +0000
Message-ID: <244892.c1646902610@nixpkgs.nixlore.dev>
In-Reply-To: <244892@nixpkgs.nixlore.dev>
References: <244892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244892#issuecomment-1646902610
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, notice how in `test-instrumentation.nix`, we have to duplicate some things like `systemd.extraConfig` and `journald.conf`: https://github.com/NixOS/nixpkgs/blob/bbaa922e7ef27c550795a2f6c3065e9b237296b2/nixos/modules/testing/test-instrumentation.nix#L100-L111

I'm not entirely sure if we should make these things the same by default or not. I suppose it's probably a good idea?
