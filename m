From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: make sparseCheckout a list of strings
Date: Mon, 07 Nov 2022 21:12:33 +0000
Message-ID: <200082.c1306198580@nixpkgs.nixlore.dev>
In-Reply-To: <200082@nixpkgs.nixlore.dev>
References: <200082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200082#issuecomment-1306198580
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I add an entry to the release notes?

If you want to. No strong feelings about it from my side.

> Instead of a breaking change, should I add a compatibility layer for handling the multi-line string and add deprecation notice?

The feature is relative new if I remember correct and had very few usages inside of nixpkgs. I think it is alright to hard error here.

> Throw an error message if a string is passed instead of a list?

Definitely. Also please add a nice short and precise message to it, so that people know what to do.

> Should the file/pattern list/array be passed to the `builder.sh` and concatenated to multi-line string in bash, or should the current approach concatenating strings in default.nix be kept?

I like the current approach. Doing such things in bash requires to be more careful and I think we should do more in nix if possible and convenient. 

> Should the current separated commits of this PR be squashed into a single commit?

No, having the fetcher and the treewide change separate is nice.
