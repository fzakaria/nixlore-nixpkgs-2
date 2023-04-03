From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't set NIX_LIB*_IN_SELF_RPATH by default
Date: Mon, 03 Apr 2023 18:06:34 +0000
Message-ID: <223861.c1494756725@nixpkgs.nixlore.dev>
In-Reply-To: <223861@nixpkgs.nixlore.dev>
References: <223861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223861#issuecomment-1494756725
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, in this case it does change `stdenv` script and forces full rebuild anyway. But does it change final binaries that much? I would normally expect `patchelf` to trim unused `RUNPATH`s out.

`patchelf` may or may not trim unused paths, but it does not change the size of the `RUNPATH` section (fills it with XXXX's if I remember correctly). Certainly I wouldn't have noticed this problem if the binaries didn't end up with different `RUNPATH`.

I suppose what you're saying is to keep working on reproducibility, ignoring this problem. That may work. However, I did see another indeterministic variation in binaries output by gcc that I suspect are caused by object files being different.
