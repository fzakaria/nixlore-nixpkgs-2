From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2_0_27: mark as insecure
Date: Sat, 22 May 2021 00:51:02 +0000
Message-ID: <111319.c846323277@nixpkgs.nixlore.dev>
In-Reply-To: <111319@nixpkgs.nixlore.dev>
References: <111319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111319#issuecomment-846323277
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri 21 May 2021, Florian Franzen wrote:
> 
> This also effects `julia` (which is aliased to `julia-lts` and finally `julia_10`). Maybe it is time to alias `julia` to `julia-stable` instead.

Well, `julia-stable` points to `julia_15` which is broken [1]. So I do not think that addresses the problem. In addition, I do not think pointing the “main” name to a release with very different behaviour is a nice surprise for our end users.

[1]: https://github.com/NixOS/nixpkgs/issues/121101

There is a patch readily available for the `release-1.0` branch to make Julia compatible with libgit2 v0.28.5 [2]. Applying this to `julia_10` is hardly rocket science and should be within about ten lines of a patch to Nixpkgs once you add pinning libgit2 to v0.28.5.

[2]: https://github.com/JuliaLang/julia/pull/40178

Edit: Spelling
