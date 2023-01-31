From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Allow an "anonymous" module with key in disabledModules
Date: Tue, 31 Jan 2023 23:35:26 +0000
Message-ID: <211855.rc1092595901@nixpkgs.nixlore.dev>
In-Reply-To: <211855.rc1092350788@nixpkgs.nixlore.dev>
References: <211855@nixpkgs.nixlore.dev> <211855.rc1092350788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211855#discussion_r1092595901
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -412,10 +413,43 @@ rec {
> [...]
> +              m.key
> +
> +            else if isFunction m
> +            then
> +              let mAttrs = m fakeArgs;
> +                  fakeArgs =
> +                    mapAttrs
> +                      (k: v: throw "If a module in 'disabledModules' is not referenced by its path, it must be identified by a 'key' attribute. Retrieving this attribute failed for ${theModule} in the 'disabledModules' of a module in '${file}', because its 'key' attribute requires the module argument '${lib.strings.escapeNixIdentifier k}' to be computed first. This is not possible, because the set of applicable modules must be determined before any configuration can be computed.")

I've removed the possibility to specify a key in a function. It's good to be careful like that, and I don't think it's a problem for users to remove this functionality.

> However an alternative idea I'd be more in favor of is to require all `imports` to have a `key`.

I don't see the benefit. The benefit comes from having more keys. Requiring those is a rather harsh incentive for such a small improvement.

Anyway, that's just future work if anything.
