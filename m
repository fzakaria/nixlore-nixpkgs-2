From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: our gcc-unwrapped expression is illegible
Date: Thu, 26 Oct 2023 05:05:46 +0000
Message-ID: <242336.c1780421756@nixpkgs.nixlore.dev>
In-Reply-To: <242336@nixpkgs.nixlore.dev>
References: <242336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242336#issuecomment-1780421756
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi So I think once we are finally per-component it really will all be better. I know that sounds like some "after the revolution it will be utopia" sort of thing, but i think the current situation of:

- GCC is not like LLVM
- GCC native is not like GCC cross

really is an awkward middle ground and this is where the pain comes from.

Yes, building GCC per component is not what upstream has in mind, but Exherbo has done it for years (see #132340) and I think it is at least stable. Looking at their code, libgcc is by far the weirdest; the others are pretty simple. Ironically, libgcc is the only we've managed to replicate their way so far.

I have been delaying on #132343 far too long, but I think after 23.11 @amjoseph-nixpkgs and I will pair to try to finish it off --- hold us to it!!

With that done

- GCC will be like LLVM
- GCC native will be like GCC cross (just as LLVM native is like LLVM cross)
- all our component-wise logic will finally start to work much, as the concepts/abstractions will be shared, and we'll *finally* start to have points of divergence << commonalities

Furthermore, with now *two* distros going this route, I think we'll have a decent shot at getting upstream to better care about this case. And I fully intended to get any patches etc. submitted upstream around. In particular, no more making the mistake I did of leaving it for later and never getting around to it with the binutils split, I promise!
