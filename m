From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/anki-sync-server: init
Date: Sun, 15 Oct 2023 07:17:22 +0000
Message-ID: <257692.rc1359799099@nixpkgs.nixlore.dev>
In-Reply-To: <257692.rc1339258557@nixpkgs.nixlore.dev>
References: <257692@nixpkgs.nixlore.dev> <257692.rc1339258557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257692#discussion_r1359799099
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/anki-sync-server.nix b/nixos/modules/services/misc/anki-sync-server.nix
> @@ -0,0 +1,153 @@
> [...]
> +        assertion =
> +          (
> +            builtins.compareVersions
> +            (elemAt (builtins.match ".*-(([0-9]+\\.)*[0-9]+)$" cfg.package.name) 0)
> +            "2.1.66"
> +          )
> +          != -1;
> +        message = "anki package <2.1.66 not supported by this module. Earliest supported commit: https://github.com/NixOS/nixpkgs/commit/05727304f8815825565c944d012f20a9a096838a";

Hmm, this flat out didn't work for me:
```
error:
       … while evaluating the attribute 'drvPath'
         at /home/user/nixpkgs/lib/customisation.nix:222:7:
          221|     in commonAttrs // {
          222|       drvPath = assert condition; drv.drvPath;
             |       ^
          223|       outPath = assert condition; drv.outPath;
       … while calling the 'derivationStrict' builtin
         at /builtin/derivation.nix:9:12: (source not available)
       (stack trace truncated; use '--show-trace' to show the full trace)
       error: value is null while a list was expected
```
Very helpful error and --show-trace didn't help as usual; sometimes nix is just bad at this... I've flat out removed the check in my test branch:
https://github.com/martinetd/nixpkgs/commit/bd6a4753f10ce96ea61db4417cddc8a1b7212b0b
but feel free to amend your commits
