From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: detect libc location at runtime
Date: Mon, 08 Aug 2022 19:40:58 +0000
Message-ID: <181431.c1208534281@nixpkgs.nixlore.dev>
In-Reply-To: <181431@nixpkgs.nixlore.dev>
References: <181431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181431#issuecomment-1208534281
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Whether we do `apple_sdk_11_0.callPackages` or `pkgsApple.sdk_11_0`, we need to have `pkgs.go` somehow annotated to use the newer SDK. When I said limitations / layer violations, what I meant is that the current `callPackages` solution does not combine, afaict. (ie.: hypothetically, if another platform needs a similar solution, I don't believe we can stack the two.)
> 
> For a `pkgsApple`-type solution, I guess we'd need some way to do similar annotation in `all-packages.nix`, but I'm not sure what that'd look like. (For example, a simple `go = pkgsApple.sdk_11_0.go` is recursive.)

Yeah, `pkgs*` are more like cross-targets that assume `pkgs` already works. I agree `pkgsApple` would not make default case simpler. At beast it would help building parallel world with non-default SDK.

> Another difference is that a `pkgsApple` annotation probably only makes sense when applied to end-user applications, whereas `callPackages` allows building individual libraries with different SDKs. (I think that answers your question about mixing packages?)

Yeah. That makes sense.

> So, there is I think good reason to at least prefer `callPackages` over `pkgsApple`. I wonder if we can slowly tackle all the breakages like this PR? (Another darwin-specific example I know of is `xcbuild`, which is currently also tied to whatever SDK it was built with. That's why it's also currently part of the set overridden by `callPackages`.)

Would putting `cmake` override along with `xcbuild` also be ~ok? AFAIU it should Just Work without patching if built against `stdenv` with modified SDK (and everything else required). That would make me a bit less nervous.

> P.S.: In an ideal world, I believe that we'd always use the latest SDK and set `-mmacosx-version-min` (the "deployment target") to the oldest version we want to support. But we don't, and I guess that's because it doesn't work well in practice?

Do @NixOS/darwin-maintainers have a vision how things should be laid out in multiple SDKs world? Reading https://github.com/NixOS/nixpkgs/issues/101229 AFAIU we normally expect only one default SDK. That is somewhat similar to linux `stdenv` that defaults to a single current compiler (and attempts to use something else frequently breaks when too old `libstdc++` gets pulled in).
