From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd.enable on 23.05 breaks raid configurations
Date: Tue, 04 Aug 2026 18:50:26 +0000
Message-ID: <236213.c5183271741@nixpkgs.nixlore.dev>
In-Reply-To: <236213@nixpkgs.nixlore.dev>
References: <236213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236213#issuecomment-5183271741
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK it should work fine now and the issue can be closed. You just need to add `boot.initrd.services.swraid.enable = true;` to your config if you need it in stage 1, but even that should be handled automatically by the `stateVersion` and generated `hardware-configuration.nix` things we've had for a while now. If something isn't working then feel free to reopen this or open a new issue with details.
