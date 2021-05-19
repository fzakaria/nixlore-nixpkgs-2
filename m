From: "wishfort36" <wishfort36@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiramisu: 1.0 -> unstable-2021-05-20
Date: Wed, 19 May 2021 23:01:16 +0000
Message-ID: <123703.r663724837@nixpkgs.nixlore.dev>
In-Reply-To: <123703@nixpkgs.nixlore.dev>
References: <123703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123703#pullrequestreview-663724837
X-GitHub-Login: wishfort36
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff itself LGTM. Now that two more commits have been added, you might want to consider adding those as well. I built the package manually as well, which compiled. During testing, I managed to find a really weird bug where when running

    $ while :; do notify-send -a $STR "hi"; done

where the app name, `$STR`, is a string of lengths 2, 5, 7, 13, 18, 20, 22, or 29 (tested up to 30), on commits after [`8eb946d`](https://github.com/Sweets/tiramisu/commit/8eb946dae0e2f98d3850d89e1bb535640e8c3266) (that is, after [`a425e43`](https://github.com/Sweets/tiramisu/commit/a425e4372627242fd9b48bc6d57991c2d867e804) as I couldn't get that one to compile), causes a segfault. This bug was reproduced on two NixOS machines, and on an Arch one as well.

I'm not sure what to do from hereon, but I think this is a good enough reason to block the PR for now. While it's an obscure bug, I still managed to coincidentally trigger it while testing. This should mean that others might be able to coincidentally trigger it as well. I'll open a issue upstream, and we'll see what happens.
