From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix Rust sysroot
Date: Fri, 10 Feb 2023 14:14:03 +0000
Message-ID: <215408.c1425868887@nixpkgs.nixlore.dev>
In-Reply-To: <215408@nixpkgs.nixlore.dev>
References: <215408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215408#issuecomment-1425868887
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd say it'd really only make sense to support the latest in Nixpkgs, as we never really have any other versions (except if we need to fix regressions, but even then...)

OK fair enough, I remember there being multiple versions, but I must be out of date.

> Do we do IFD in-tree or are you talking about your copy? (I can't find IFD in either.)

Sorry, it is not trivial find. The *caller* of the stuff I linked, https://github.com/alamgu/alamgu/blob/develop/per-device.nix#L113-L121 does the IFD.

> What would this do over the `update-lockfile.sh` script -- as in, what needs IFD?

This is getting into https://github.com/NixOS/rfcs/pull/109/files, but basically I feel that maintainer scripts that are better sandboxed are more reliable. My memory is hazy at this point, but I recall when I vendored this stuff not only was the Nixpkgs stuff out of date, but the update script was not working.

The update script I envision today *wouldn't* do IFD, but it *would* call `crate2nix` inside a derivation (`crate2nix-tools.generatedCargoNix ...`). It would then copy the result of that into Nixpkgs. This ensures as much of process is pure/reproduciable as possible. Does that make sense?
