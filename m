From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion when evaluating NetBSD
Date: Wed, 14 Apr 2021 14:35:41 +0000
Message-ID: <119323.c819567497@nixpkgs.nixlore.dev>
In-Reply-To: <119323@nixpkgs.nixlore.dev>
References: <119323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119323#issuecomment-819567497
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would this work as a work-around?
>
> ```
>  separateDebugInfo = stdenv.hostPlatform.isLinux &&  stdenv.cc.isGNU;
> ```
>
> Or do we need the netbsd namespace on Linux as well?

It's good to have on Linux -- lots of the stuff in there is portable.
And we definitely need it on Darwin, because we use bits of NetBSD
whenever macOS is insufficient.
