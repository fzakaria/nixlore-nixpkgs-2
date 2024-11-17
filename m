From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `-iframework` wrongly passed to certain targets of GCC on Darwin host
Date: Sun, 17 Nov 2024 23:46:16 +0000
Message-ID: <257258.c2481679669@nixpkgs.nixlore.dev>
In-Reply-To: <257258@nixpkgs.nixlore.dev>
References: <257258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257258#issuecomment-2481679669
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have been fixed by #346043, since there's no longer anything in `stdenv` which contains `$out/Library/Frameworks` and triggers this: https://github.com/NixOS/nixpkgs/blob/b0fb9600be0838cbb8fcd7679527c65ff1070cdc/pkgs/build-support/cc-wrapper/setup-hook.sh#L75-L77

Are there any other `.framework`s in nixpkgs which still need that hook, or can it be removed now?

As for the more fundamental reason for the bug, I think what's happening is that when you put a cross compiler into `nativeBuildInputs`, you're saying to `stdenv` 'I declare that this package runs on this derivation's build platform, and targets this derivation's host platform'; and so as a result, it gives the cross compiler all the things which run on the host platform (`buildInputs`, which I think used to include `darwin.CF` by default) to link against, include headers from, etc. As a workaround, you can put the compiler in `depsBuildTarget` instead, since you probably don't have anything in `depsTargetTarget` for `stdenv` to try and pass to the cross compiler.
