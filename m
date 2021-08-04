From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkShellMinimal: Create an ultra minimal nix-shell
Date: Wed, 04 Aug 2021 12:49:59 +0000
Message-ID: <132617.rc682583757@nixpkgs.nixlore.dev>
In-Reply-To: <132617.patch.d6a34c27a82d@nixpkgs.nixlore.dev>
References: <132617@nixpkgs.nixlore.dev> <132617.patch.d6a34c27a82d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132617#discussion_r682583757
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkshell/minimal.nix b/pkgs/build-support/mkshell/minimal.nix
> @@ -0,0 +1,47 @@
> [...]
> +    echo
> +    echo "This derivation is not meant to be built, aborting";
> +    echo
> +    exit 1
> +  '';
> +
> +  system = builtins.currentSystem;
> +} // attrs)

So all attrs behave like `passthru`? That diverges a lot from normal nix-shell, which I don't think is desirable.
May I suggest the following for tooling to pick up on as well:

```suggestion
} // {
  isShell = true;
  phases = ["nobuildPhase"];
} // (attrs.passthru or {}))
```
