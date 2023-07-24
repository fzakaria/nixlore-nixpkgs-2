From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Mon, 24 Jul 2023 05:08:17 +0000
Message-ID: <244737.c1647217511@nixpkgs.nixlore.dev>
In-Reply-To: <244737@nixpkgs.nixlore.dev>
References: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1647217511
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While you have a good point there, it doesn't explain two things.

1. Why does no one else have this problem?
2. Why is *everything else* also being unmounted? That is positively antithetical to the dependency relationship between `initrd-switch-root.service` and `initrd-fs.target`.

> (And I think even this entry is wrong because I think it should be where=/sysroot, not where=/).

No, it appends that implicitly correctly.
