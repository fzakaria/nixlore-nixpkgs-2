From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq fails to open external links
Date: Wed, 05 Apr 2023 22:01:56 +0000
Message-ID: <218471.c1498212563@nixpkgs.nixlore.dev>
In-Reply-To: <218471@nixpkgs.nixlore.dev>
References: <218471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218471#issuecomment-1498212563
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, I had the wrong PR number. It's this one. https://github.com/NixOS/nixpkgs/pull/219281

I fixed an issue by using `appimage-run`, but that runs in a chroot environment. The programs installed outside of the chroot env can't be run from within the chroot env, which was the root of this issue (and others, as mentioned in the PR). The PR reverted it and it probably just took a while to get backported.

@vrinek  can you confirm that it works for you now? (please check that your logseq now uses electron and not `appimage-run`)
