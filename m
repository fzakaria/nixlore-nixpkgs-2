From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-ppd-files: use `meta` and `passthru` directly
Date: Mon, 10 Apr 2023 17:27:30 +0000
Message-ID: <224178.rc1161919200@nixpkgs.nixlore.dev>
In-Reply-To: <224178.patch.fcbf9c6415e9@nixpkgs.nixlore.dev>
References: <224178@nixpkgs.nixlore.dev> <224178.patch.fcbf9c6415e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224178#discussion_r1161919200
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-ppd-files/default.nix b/pkgs/build-support/setup-hooks/patch-ppd-files/default.nix
> @@ -4,22 +4,11 @@
> [...]
> -)
> +makeSetupHook {
> +  name = "patch-ppd-files";
> +  substitutions.which = lib.attrsets.getBin which;
> +  substitutions.awkscript = ./patch-ppd-lines.awk;
> +  passthru.tests.test = callPackage ./test.nix {};
> +  meta.description = "setup hook to patch executable paths in ppd files";
> +  meta.maintainers = [ lib.maintainers.yarny ];

```suggestion
  substitutions = {
    which = lib.getBin which;
    awkscript = ./patch-ppd-lines.awk;
  };
  passthru.tests.test = callPackage ./test.nix {};
  meta = {
    description = "setup hook to patch executable paths in ppd files";
    maintainers = [ lib.maintainers.yarny ];
  };
```
