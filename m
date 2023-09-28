From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] glibc: 2.37-39 -> 2.38-23
Date: Thu, 28 Sep 2023 12:27:04 +0000
Message-ID: <247401.c1739057176@nixpkgs.nixlore.dev>
In-Reply-To: <247401@nixpkgs.nixlore.dev>
References: <247401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247401#issuecomment-1739057176
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given no bugreports known to me, would you mind filing one against swift describing said problem? If you'd need assistance, let me know! If you want to test things first, you'll probably want to use [e016224](https://github.com/NixOS/nixpkgs/commit/e016224a79188a353b1ba046205906da41cce8de) as a base since Hydra has built quite a lot for x86_64-linux at least.

I think I have a patch, but I won’t be able to test it until this evening. They check the return value of `fopen` for `nil`, which can be trivially replaced by `guard let` to conditionally unwrap the optional.

> > It technically is, but the situation isn’t great. There are portability issues between Linux and Darwin due to different Foundation implementations. (There’s a rewrite that should help, but it’s not ready yet.)
> 
> To me this sounds like this alone doesn't qualify for a full revert on staging then, though.

I wouldn’t revert the glibc update just on account of Swift.
