From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Certain nginx modules fail to build
Date: Fri, 21 Jul 2023 20:27:48 +0000
Message-ID: <182935.c1646205569@nixpkgs.nixlore.dev>
In-Reply-To: <182935@nixpkgs.nixlore.dev>
References: <182935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182935#issuecomment-1646205569
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `disallowedReferences` is broken.

I'm building `nginxQuic` with additional `nginxModules.opentracing`. I've checked the build log, and it contains modules for `rtmp`, `dav`, `moreheaders` and `opentracing` (subdirectory `opentracing`). So far so good. I've also ran `nix repl` to check the attributes of the resulting `nginxQuic` derivation, and it has ALL OF THOSE MODULES IN `disallowedReferences`!

What I'm getting from this is that `disallowedReferences` contains ALL of the modules that you add to Nginx, but it only triggers when the path leads to a subfolder.

Running a quick recursive grep leads to me believe that this is by design, actually. `disallowedReferences` is supposed to point to Nix derivations only, hence it expects a valid store path (no subdirs). We compile in the modules, so nothing in the resulting derivation references the submodule sources. But if we make `src` a string by adding another string to it, then it's no longer a store path, and we include modules into compilation by their `src`. There is probably some bizarre behavior that is caused by `src` being a string.

I think we should revert #173721. I don't think there's an easy fix here, and I don't think our build process for modules is very sane to begin with, because our including of `src`s instead of actual derivations is what causes this problem (and probably more).
