From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd.enable on 23.05 breaks raid configurations
Date: Tue, 06 Jun 2023 13:17:20 +0000
Message-ID: <236213.c1578752580@nixpkgs.nixlore.dev>
In-Reply-To: <236213@nixpkgs.nixlore.dev>
References: <236213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236213#issuecomment-1578752580
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius Not sure how we would detect that a warning/assertion is necessary. It's not like we can actually see the disk topology at eval time. We could make some guesses like "I see you used `/dev/md0` for your root device but haven't enabled initrd swraid", but that will be pretty far from perfect, especially considering most people use a `by-label` or `by-uuid` link instead of a kernel devname like `md0` that indicates what kind of thing it is.
