From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: installation hard-fails when no bootloader was previously installed
Date: Thu, 16 Jan 2025 03:18:38 +0000
Message-ID: <201677.c2594393039@nixpkgs.nixlore.dev>
In-Reply-To: <201677@nixpkgs.nixlore.dev>
References: <201677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201677#issuecomment-2594393039
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit this and worked around it by temporarily setting `boot.loader.systemd-boot.graceful = true;`.  
That passes `--graceful` to `bootctl` which makes it exit 0/succeed.

EDIT: related issue: https://github.com/NixOS/nixpkgs/issues/331170
