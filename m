From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: detect libc location at runtime
Date: Mon, 08 Aug 2022 18:35:53 +0000
Message-ID: <181431.c1208470797@nixpkgs.nixlore.dev>
In-Reply-To: <181431@nixpkgs.nixlore.dev>
References: <181431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181431#issuecomment-1208470797
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I rushed the last comment a bit, and made some small edits to it just now.

I think a relevant previous comment is https://github.com/NixOS/nixpkgs/pull/176661#issuecomment-1176864082, quoting:

> I tried a PoC `pkgsApple.sdk_<version>`, but that didn’t work. It requires a lot of rebuilds, which broke in a few places (see my comments on [Matrix](https://matrix.to/#/#macos:nixos.org)). I also fear it would result in tons of extra packages built by Hydra that wouldn’t be used.

I can't easily find the Matrix discussion mentioned, unfortunately.

From what I can tell, a `pkgsMusl` or `pkgsLLVM` is there for the user to specifically request an alternate build of some package? Whereas what we want here is to simply have a working `nix-env -iA go` on Darwin (and the user shouldn't have to care what SDK is used.)

Whether we do `apple_sdk_11_0.callPackages` or `pkgsApple.sdk_11_0`, we need to have `pkgs.go` somehow annotated to use the newer SDK. When I said limitations / layer violations, what I meant is that the current `callPackages` solution does not combine, afaict. (ie.: hypothetically, if another platform needs a similar solution, I don't believe we can stack the two.)

For a `pkgsApple`-type solution, I guess we'd need some way to do similar annotation in `all-packages.nix`, but I'm not sure what that'd look like. (For example, a simple `go = pkgsApple.sdk_11_0.go` is recursive.)

Another difference is that a `pkgsApple` annotation probably only makes sense when applied to end-user applications, whereas `callPackages` allows building individual libraries with different SDKs. (I think that answers your question about mixing packages?)

So, there is I think good reason to at least prefer `callPackages` over `pkgsApple`. I wonder if we can slowly tackle all the breakages like this PR? (Another darwin-specific example I know of is `xcbuild`, which is currently also tied to whatever SDK it was built with. That's why it's also currently part of the set overridden by `callPackages`.)

I wonder if we can maybe even reduce the amount of overrides to just be limited to the `darwin.*` namespace, so we could potentially drop `callPackages` and replace it with a simple `// optionalAttrs stdenv.isDarwin darwin.pkgs_11_0` (which does combine). But that's probably wishful thinking, as https://github.com/NixOS/nixpkgs/pull/180931 is currently set to expand the overrides.

P.S.: In an ideal world, I believe that we'd always use the latest SDK and set `-mmacosx-version-min` (the "deployment target") to the oldest version we want to support. But we don't, and I guess that's because it doesn't work well in practice?
