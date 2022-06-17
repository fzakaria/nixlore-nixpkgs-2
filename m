From: "WhyNotHugo" <WhyNotHugo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gopls fails due to `GOPROXY=off`
Date: Fri, 17 Jun 2022 09:25:46 +0000
Message-ID: <177632.c1158684758@nixpkgs.nixlore.dev>
In-Reply-To: <177632@nixpkgs.nixlore.dev>
References: <177632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177632#issuecomment-1158684758
X-GitHub-Login: WhyNotHugo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I read the source a bit, and have two suggestions:
>
>     what if you build gopls from source in this workspace? does that work?
>     does setting allowImplicitNetworkAccess work around this issue?

I'm not building `gopls`; I'm using the one provided by nixpkgs as_is. I'm not
entirely certain how to build it inside this environment. Any pointers?

---

FWIW, the arch package works out the box, and doesn't seem to be changing any upstream defaults. This makes me think it's _not_ an upstream issue: https://github.com/archlinux/svntogit-community/blob/packages/gopls/trunk/PKGBUILD

---

Using `-logfile` creates an empty log file and never writes anything to it, even when using `-vv`.

Does `gopls` work for anyone else here? I find that for projects with _any_ dependencies, most functionality will fail entirely with the same error.
