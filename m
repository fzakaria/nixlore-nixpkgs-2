From: "plougher" <plougher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: reproducible squashfs images: hard links
Date: Thu, 25 Feb 2021 23:34:37 +0000
Message-ID: <114331.c786303990@nixpkgs.nixlore.dev>
In-Reply-To: <114331@nixpkgs.nixlore.dev>
References: <114331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114331#issuecomment-786303990
X-GitHub-Login: plougher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't really a Squashfs issue, as Mksquashfs does exactly what it is supposed to do.  If the source has hardlinks then Mksquashfs preserves them.

But, I can see a reason why the source might use hardlinks (saving space), and where it might be desirable to instead store them as duplicates in the Squashfs image, as Squashfs doesn't need to hardlink them to save space.

So I have added a -no-hardlinks option here

https://github.com/plougher/squashfs-tools/commit/c37bb4da4a5fa8c1cf114237ba364692dd522262
