From: "urlordjames" <urlordjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drogon: 1.6.0 -> 1.7.0
Date: Sun, 20 Jun 2021 01:02:21 +0000
Message-ID: <127436.c864483238@nixpkgs.nixlore.dev>
In-Reply-To: <127436@nixpkgs.nixlore.dev>
References: <127436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127436#issuecomment-864483238
X-GitHub-Login: urlordjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Result of `nixpkgs-review pr 127436` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> > > 1 package failed to build:
> > 
> > 
> > @ethancedwards8 I don't have a Mac to test this on, any chance you could send a gist of the log? In the meantime I'll mark as broken on darwin.
> 
> Sure thing. https://termbin.com/7c6r

Think I found the culprit:
https://github.com/NixOS/nixpkgs/blob/bad3ccd099ebe9a8aa017bda8500ab02787d90aa/pkgs/os-specific/linux/util-linux/default.nix#L72
Looks to me like `libuuid` on nixpkgs is provided by `util-linux` and thus doesn't support Darwin.  Thanks for bringing this to my attention.  I think I can fix this by using `libossp_uuid` instead.  I'll try this out when I get the chance.
