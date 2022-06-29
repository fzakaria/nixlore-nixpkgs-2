From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improving NixOS support of flake
Date: Wed, 29 Jun 2022 17:22:55 +0000
Message-ID: <178837.c1170265016@nixpkgs.nixlore.dev>
In-Reply-To: <178837@nixpkgs.nixlore.dev>
References: <178837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178837#issuecomment-1170265016
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for this reply coming late. I had to deal with other things, and it took some time to digest your last post.

According to the description of `specialArgs`, its designed purpose is to accommodate values that must be available _before_ module evaluation:
```
<para>
 Whereas option values can generally depend on other option values
 thanks to laziness, this does not apply to <literal>imports</literal>, which
 must be computed statically before anything else.
</para>

<para>
 For this reason, callers of the module system can provide <literal>specialArgs</literal>
 which are available during import resolution.
</para>
```
With this criterion, `config` should not be included in `specialArgs` due to its recursive nature. For a similar reason, I think `flake` should not be included in `sepcialArgs` as well, to avoid e.g. the possible surprising behavior that you mentioned.

The counterpart of `modulesPath` to a flake could be its `sourceInfo`, as defined in [call-flake.nix](https://github.com/NixOS/nix/blob/b7eb4ac1692e289912f3988c0e28bb2c778a4f7a/src/libexpr/flake/call-flake.nix#L12). It appears to be proper to include this value in `specialArgs` instead, and we can extract it right from the passed-in `self` argument.
