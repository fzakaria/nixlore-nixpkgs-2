From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: fix static build
Date: Wed, 25 Nov 2020 22:36:31 +0000
Message-ID: <100906.rc530677030@nixpkgs.nixlore.dev>
In-Reply-To: <100906.rc507177930@nixpkgs.nixlore.dev>
References: <100906@nixpkgs.nixlore.dev> <100906.rc507177930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100906#discussion_r530677030
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -72,6 +72,18 @@ stdenv.mkDerivation rec {
> [...]
> +  # During static build, configure flag fails to recognize "libedit",
> +  # since it uses "pkg-config" which reports "-ledit" LDFLAGS, while
> +  # "-ledit -lncurses" actually needed (this is what used if pkg-config
> +  # is not available). Not sure why it works during dynamic build.
> +  #
> +  #     ~kaction
> +  + optionalString stdenv.hostPlatform.isStatic ''
> +    export NIX_LDFLAGS="$NIX_LDFLAGS -lncurses"

@KAction with the latest force-push

>  [https://avatars2.githubusercontent.com/u/44864956?s=60&amp;u=61707779a5c318798f6ddcb7e025c6ed8b4c3f19&amp;v=4](/KAction) [KAction](/KAction) [force-pushed](/NixOS/nixpkgs/compare/4879ea90342ea3afa4f301b3fab44a8ec3e7c3e7..56a01c2dc87c407b05156d34985b968e097a27c5) the KAction:openssh branch from [`4879ea9`](/NixOS/nixpkgs/commit/4879ea90342ea3afa4f301b3fab44a8ec3e7c3e7) to [`56a01c2`](/NixOS/nixpkgs/commit/56a01c2dc87c407b05156d34985b968e097a27c5) [22 hours ago](#event-4035340020)

you're moving back to the `NIX_LDFLAGS` approach -- just checking that it's intended.

I saw the updated commit message:
```
openssh: fix static, with-kerberos build

Error messages without this patch are quite misleading: they are
complaining about compilation where root of the problem is configure
stage.

Without these extra linking flags (mostly extracted from pkg-config
database), configure flag interprets undefined reference as missing
header/function error, resulting in problems at compile time.
```
so probably it's intended, and I think that's fine if there is no other way, but I'd definitely put that into a comment that explains that that is the reason why we're using `NIX_LDFLAGS` here for now, and also the concrete invocation that made you end up with those specific `-l` flags, so that we know how to update it.

Also, if you've already investigated that topic/failure a bit further, it would be great to post that info here.
