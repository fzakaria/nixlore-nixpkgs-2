From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrootenv: ignore SIGINT while waiting for child
Date: Mon, 28 Jul 2025 22:17:17 +0000
Message-ID: <95360.c3130022763@nixpkgs.nixlore.dev>
In-Reply-To: <95360@nixpkgs.nixlore.dev>
References: <95360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95360#issuecomment-3130022763
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still carrying this patch in my local nixpkgs, so I decided to take a look at the state of things chrootenv and bwrap.

The bubblewrap issue is still open: https://github.com/containers/bubblewrap/issues/369, and there's been a lot of discussion in the referenced PRs.

Someone on there suggested running `setpgid -f [command]` inside the wrapper, and that does fix ^C in both wrappers, but breaks ^Z.

The most promising fix seems to be: https://github.com/containers/bubblewrap/pull/586.
