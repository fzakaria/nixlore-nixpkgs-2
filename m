From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby: Make it possible for it to not reference cc at all
Date: Sat, 07 Nov 2020 18:04:36 +0000
Message-ID: <90151.rc519202307@nixpkgs.nixlore.dev>
In-Reply-To: <90151.patch.9db44f61a78a@nixpkgs.nixlore.dev>
References: <90151@nixpkgs.nixlore.dev> <90151.patch.9db44f61a78a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90151#discussion_r519202307
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -44,11 +44,22 @@ let
> [...]
> +      # - In $out/lib/libruby.so and/or $out/lib/libruby.dylib
> +      #
> +      # Since some Gems require JIT support, there's probably no
> +      # escape from this reference. Hence, it was decided to enable this
> +      # feature by default, as it's enabled by default by ruby's ./configure
> +      # script. If you'd like to have a ruby without reference to cc, setting
> +      # JitSupport to false should remove all known references mentioned above.
> +      , removeReferencesTo, JitSupport ? true

nitpick, this variable should be in camelCase
```suggestion
      , removeReferencesTo, jitSupport ? true
```
besides that, LGTM
