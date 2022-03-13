From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDunePackage: Use dune 2 by default
Date: Sun, 13 Mar 2022 05:32:15 +0000
Message-ID: <163766.c1066030250@nixpkgs.nixlore.dev>
In-Reply-To: <163766@nixpkgs.nixlore.dev>
References: <163766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163766#issuecomment-1066030250
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the `useDune2` option should stay, just default to `true` instead of `false`. This means that all derivations that set it explicitly will continue working and only ones that _require_ dune 1 need adjustment.
> 
> Also don't forget to add a changelog entry.

I decided to deprecate it and just reverse the meaning, so `useDune2 = true` means `useDune1 = false;` and vice versa.
Is this OK? Also added a warning so that people will notice that they should change it.

I'll write a changelog entry as a separate commit so that it's easier to find while reviewing since I'm not sure what to write there.
