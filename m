From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtool,libtool_1_5: don't fix libtool
Date: Fri, 08 Jul 2022 09:56:58 +0000
Message-ID: <180018.c1178792932@nixpkgs.nixlore.dev>
In-Reply-To: <180018@nixpkgs.nixlore.dev>
References: <180018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180018#issuecomment-1178792932
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a bit more time now and was able to look at this more closely than "won't break anything"...

> Otherwise, libtool will install scripts into other packages that are already "fixed", but for the environment libtool was built in.

Just to be clear, the problematic "fixing" you refer to is `NIX_LDFLAGS` and `sys_lib_search_path` introduced in f1166e0bbbc5b2ab0b39a622499223dcfe9b467a, not the `s_/usr/bin/file_file_g` introduced in 97c43828fb7e016b4ee8fe434bc4d5e0b8a8b4be, right?

97c43828fb7e016b4ee8fe434bc4d5e0b8a8b4be has no effect on libtool>=2.4.7; it's a no-op.  When it does have an effect, that effect is independent of the build environment.  If `fixLibtool()` needs to be disabled in other places due to "build environment contamination" we should probably make it possible to disable it separately from the `s_/usr/bin/file_file_g` fix, since the latter does not cause contamination.

I overlooked the case of `libtool_1_5`, but I don't think it's worth addressing.  `libtool_1_5` isn't used by anything in nixpkgs other than a single maintainerless package of Canon i686 binary printer drivers.  Perhaps the time to retire `libtool_1_5` draws near?  If not, [its fetchurl banner should be removed](https://github.com/NixOS/nixpkgs/pull/180672).
