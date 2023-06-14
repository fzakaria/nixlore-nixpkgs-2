From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Wed, 14 Jun 2023 19:21:01 +0000
Message-ID: <202526.c1591849478@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#issuecomment-1591849478
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The gain(s), if any, aren't likely in compile time. As znver3 has another instruction set, which may result in "faster" execution time in some cases. Interesting benefits are likely on all those SIMD. As example this PR (defaulting to x86-64-v2) would enable compilation with SSE3 instructions. There are usecases that will possibly benefit in runtime execution if that instructions are usable. 
If there is a measurable and reliable performance increase 
on the daily jobs is another question. (Which was the main discussion on the PR so far). Because enabling that instructions will result that older CPUs without those instructions will not be able to run the code.

Tho that is not really related to this PR as znverX is already possible (even without that PR) but it's not the default (which i obviously a good idea, as not everyone has a znver3 compatible CPU), but you can still use that by setting GCC arch with the respective value, but you will result in compile everything by yourself when setting that globally.
