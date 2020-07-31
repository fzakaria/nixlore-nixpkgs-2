From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: Use args ? attr for passthru (closes #94246)
Date: Fri, 31 Jul 2020 02:11:24 +0000
Message-ID: <94251.rc463368845@nixpkgs.nixlore.dev>
In-Reply-To: <94251.patch.612f3324c918@nixpkgs.nixlore.dev>
References: <94251@nixpkgs.nixlore.dev> <94251.patch.612f3324c918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94251#discussion_r463368845
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -636,34 +636,34 @@ stdenv.mkDerivation ({
> [...]
> +// optionalAttrs (args ? patches)                { inherit patches; }
> +// optionalAttrs (args ? patchPhase)             { inherit patchPhase; }
> +// optionalAttrs (args ? preConfigure)           { inherit preConfigure; }
> +// optionalAttrs (args ? postConfigure)          { inherit postConfigure; }
> +// optionalAttrs (args ? preBuild)               { inherit preBuild; }
> +// optionalAttrs (args ? postBuild)              { inherit postBuild; }
> +// optionalAttrs (args ? doBenchmark)            { inherit doBenchmark; }
> +// optionalAttrs (args ? checkPhase)             { inherit checkPhase; }

In this PR, it looks like you're changing lines like

```nix
// optionalAttrs (checkPhase != "")     { inherit checkPhase; }
```

to lines like

```nix
// optionalAttrs (args ? checkPhase)             { inherit checkPhase; }
```

I think I understand your argument as to why this is a good change, but the logic changes slightly.  Instead of comparing `checkPhase` to the empty string, you're now just checking whether `args` has a `checkPhase` field.

Is this going to cause any subtle bugs for users using things like `checkPhase` is a weird way?

It is hard to say whether this PR is okay, because I don't quite understand all the ramifications of this change.
