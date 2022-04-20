From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncdu_2: CPU features impurity
Date: Wed, 20 Apr 2022 20:25:54 +0000
Message-ID: <169461.c1104425909@nixpkgs.nixlore.dev>
In-Reply-To: <169461@nixpkgs.nixlore.dev>
References: <169461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169461#issuecomment-1104425909
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like ncdu is using a standard `zig build` which means you can pass, e.g. `-Dtarget=$ARCH-$OS-$ABI` for a cross-compiled build. For example, `x86_64-linux-gnu`. This will use "baseline" CPU features instead of targeting the host. If you want to be more precise, you can additionally pass a `-Dcpu` parameter to selectively enable or disable specific CPU features. In theory, these should be accessible from the stdenv.

I suggest to additionally pass the glibc version, like this: `x86_64-linux-gnu.2.31` (replacing "2.31" with the data from stdenv). Otherwise zig will target a glibc version that is older than necessary.
