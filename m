From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't set NIX_LIB*_IN_SELF_RPATH by default
Date: Mon, 03 Apr 2023 17:45:53 +0000
Message-ID: <223861.c1494730081@nixpkgs.nixlore.dev>
In-Reply-To: <223861@nixpkgs.nixlore.dev>
References: <223861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223861#issuecomment-1494730081
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, in this case it does change `stdenv` script and forces full rebuild anyway. But does it change final binaries that much? I would normally expect `patchelf` to trim unused `RUNPATH`s out. Thus there is a slight change that future changes (not as drastic as this) might have a better chance of hitting cache.
