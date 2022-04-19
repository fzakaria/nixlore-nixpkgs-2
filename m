From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: file 'REPEAT' was not found in the Nix search path
Date: Tue, 19 Apr 2022 10:43:00 +0000
Message-ID: <163374.c1102492079@nixpkgs.nixlore.dev>
In-Reply-To: <163374@nixpkgs.nixlore.dev>
References: <163374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163374#issuecomment-1102492079
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Afterwards, you can even `nix-env -e nix` to remove the stable version and it still works. I'm not sure why.

The bug is only triggered when installing/upgrading *multiple* packages, which share some attributes (the sharing comes from evaluating `<nixpkgs>` *once* in the same `nix-env` execution, there's no deduplication with what's already in the profile manifest).
(that was the source of my confusion in https://github.com/NixOS/nixpkgs/issues/163374#issuecomment-1086903595 as well)

So you only need the workaround *once* (to "repair" the profile manifest), then either:
1. upgrade to a version of Nix without the bug
2. don't install/upgrade multiple packages at once
    * if you must, you can use the workaround again afterwards
