From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 13.2 fails to start
Date: Wed, 18 Jan 2023 16:38:15 +0000
Message-ID: <211117.c1387364039@nixpkgs.nixlore.dev>
In-Reply-To: <211117@nixpkgs.nixlore.dev>
References: <211117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211117#issuecomment-1387364039
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jys1670 I see the missing `libnvrtc.so` error, which I'll fix in another PR, thanks. Also, do you mind if I adopt your FHS approach later?
> 
> Anyway, you running into the same problem here sounds like the problem is introduced by the new version instead of the installation script, which needs more investigation.

Sure, I don't mind! 

As for installation script, I think that  "generalization" of installation process of different mathematica version causes problems.
A while ago I tried to update `13.0.1` to `13.1.0` and old `qt platform plugin` error occurred. I solved it with bruteforce approach: randomly reduced amount of elements in `buildInputs` from nixpkgs mathematica until it worked. It was funny, if you put more things than needed - error appears, if you put too few - error, but different one. Okay, version `13.1.0` worked, but looks like old ones became broken (I don't remember which version I tried exactly, but whatever, I was happy with `13.1.0`).

Then, once `13.2.0` got released, my derivation for `13.1.0` with replaced 13.2 `src` did not seem to work, once again `qt platform plugin` error. This is when i gave up on autopatchelf approach, it just takes too much time to test.
Instead I used that FHS hack and `strace -f -e trace=openat mathematica-fhs` to track minimum amount of needed dependencies (creation of different FHS envs is really fast, mathematica is not reinstalled) and got it working.
