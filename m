From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot rewrites all boot files on every rebuild.
Date: Sat, 06 May 2023 21:35:41 +0000
Message-ID: <226168.c1537227464@nixpkgs.nixlore.dev>
In-Reply-To: <226168@nixpkgs.nixlore.dev>
References: <226168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226168#issuecomment-1537227464
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KFearsoff I don't think that would change anything. The problem would be that when we run `append-initrd-secrets`, it will append secrets to initrd even if they're already there.

The *correct* thing to do here is to migrate to `systemd-stub` and use its "Companion Files" feature. But that's a whole other endeavor
