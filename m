From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-prctl: disabled tests causing build failure
Date: Mon, 14 Dec 2020 05:21:02 +0000
Message-ID: <106875.rc542118693@nixpkgs.nixlore.dev>
In-Reply-To: <106875.patch.d29570fd37ed@nixpkgs.nixlore.dev>
References: <106875@nixpkgs.nixlore.dev> <106875.patch.d29570fd37ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106875#discussion_r542118693
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-prctl/default.nix b/pkgs/development/python-modules/python-prctl/default.nix
> @@ -13,9 +14,21 @@ buildPythonPackage rec {
> [...]
> +    # The Nix build sandbox has no_new_privs already enabled
> +    "test_no_new_privs"
> +
> +    # The Nix build sandbox has seccomp already enabled
> +    "test_seccomp"
> +
> +    # The Nix build sandbox has speculation_ctrl already enabled
> +    "test_speculation_ctrl"

Not exactly; it's not specific to the Nix build sandbox. The comment should be something like:
```
# This will fail if prctl(PR_SET_SPECULATION_CTRL, PR_SPEC_FORCE_DISABLE) has been set system-wide, even outside the sandbox
```
