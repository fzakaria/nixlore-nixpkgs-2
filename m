From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot rewrites all boot files on every rebuild.
Date: Sun, 16 Apr 2023 20:39:30 +0000
Message-ID: <226168.c1510480613@nixpkgs.nixlore.dev>
In-Reply-To: <226168@nixpkgs.nixlore.dev>
References: <226168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226168#issuecomment-1510480613
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do we really wish to change the secrets embedded in old generations? I'd expect those generations to be untouched, so that I can reliably go back to an old generation and have it boot like it did when I created it.

Well that would certainly be a change from current behavior. Changing secrets in old generations is important because secrets do get rotated / updated, and it's very important to keep them up to date in the initrd of any generation you would want to boot; an old secret is a broken secret.
