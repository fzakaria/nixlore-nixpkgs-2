From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] glibc: 2.37-39 -> 2.38-23
Date: Thu, 28 Sep 2023 08:38:24 +0000
Message-ID: <247401.c1738718459@nixpkgs.nixlore.dev>
In-Reply-To: <247401@nixpkgs.nixlore.dev>
References: <247401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247401#issuecomment-1738718459
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Swift can import C headers.

That's the part I was missing. If that happens, then I'm pretty sure we've found the culprit already. That said, given that it's UB to do `fclose(NULL)` apparently, that's actually a fairly sensible decision IMHO.

I skimmed over the bugreports for Swift already and I haven't found a bugreport so far. The problem is that I've seen quite a bunch of codepaths doing essentially `let fp = fopen(...); defer { fclose(fp); }` and all of that requires fixing now.

Given no bugreports known to me, would you mind filing one against swift describing said problem? If you'd need assistance, let me know! If you want to test things first, you'll probably want to use e016224 as a base since Hydra has built quite a lot for x86_64-linux at least.

> It technically is, but the situation isn’t great. There are portability issues between Linux and Darwin due to different Foundation implementations. (There’s a rewrite that should help, but it’s not ready yet.)

To me this sounds like this alone doesn't qualify for a full revert on staging then, though.
