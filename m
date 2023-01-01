From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nativeCheckInputs
Date: Sun, 01 Jan 2023 18:03:54 +0000
Message-ID: <206742.rc1059780949@nixpkgs.nixlore.dev>
In-Reply-To: <206742.patch.dcfdd9d8da7d@nixpkgs.nixlore.dev>
References: <206742@nixpkgs.nixlore.dev> <206742.patch.dcfdd9d8da7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206742#discussion_r1059780949
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix b/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix
> @@ -48,7 +49,8 @@ let
>      # Run tests after install, at which point we've done all TCLLIBPATH setup
>      doCheck = false;
>      doInstallCheck = attrs.doCheck or ((attrs ? doInstallCheck) && attrs.doInstallCheck);

Maybe more similar to the new lines for installCheckInputs and nativeInstallCheckInputs:

```nix
   doInstallCheck = attrs.doCheck or (attrs.doInstallCheck or false);
```

Or maybe instead of (or in addition to) `false`, use the `config.doCheckByDefault` ?
