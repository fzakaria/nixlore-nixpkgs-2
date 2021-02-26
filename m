From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: reproducible squashfs images: hard links
Date: Fri, 26 Feb 2021 10:46:08 +0000
Message-ID: <114331.c786568286@nixpkgs.nixlore.dev>
In-Reply-To: <114331@nixpkgs.nixlore.dev>
References: <114331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114331#issuecomment-786568286
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This isn't really a Squashfs issue, as Mksquashfs does exactly what it is supposed to do.

Sorry, I didn't mean to imply that and agree that there's nothing wrong with the `mksquashfs` implementation (I've quoted "fix" because I didn't consider it a bug but my brief text is of course not clear enough / misleading and that's my fault - I just didn't know that you'll read it before I'd open a proper upstream "issue").
Anyway, my aim was only to suggest this as a new feature as it could help with reproducibility issues that originate outside of `mksquashfs` control (in this case our inability to preserve hard-links in our Nix ARchives (NARs) and outside of Nixpkgs e.g. in cases where the hard-links are lost while extracting a tar archive to a filesystem that doesn't support them - none of this would be `mksquashfs`'s fault at all but IMO for r13y it's the easiest solution/workaround to resolve this issue when generating the image by "normalizing" the files there).

> So I have added a -no-hardlinks option here

@plougher Wow, that's totally awesome, thank you very very much! :)
