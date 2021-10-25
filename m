From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchpatch: add "decoder" argument for gerrit
Date: Mon, 25 Oct 2021 19:26:45 +0000
Message-ID: <133604.rc735895820@nixpkgs.nixlore.dev>
In-Reply-To: <133604.rc735546552@nixpkgs.nixlore.dev>
References: <133604@nixpkgs.nixlore.dev> <133604.rc735546552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133604#discussion_r735895820
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpatch/default.nix b/pkgs/build-support/fetchpatch/default.nix
> @@ -5,11 +5,20 @@
> [...]
>  let
>    # 0.3.4 would change hashes: https://github.com/NixOS/nixpkgs/issues/25154
>    patchutils = buildPackages.patchutils_0_3_3;
>  in
> -{ stripLen ? 0, extraPrefix ? null, excludes ? [], includes ? [], revert ? false, ... }@args:
> +
> +{ stripLen ? 0
> +, decode ? "cat" # custom command to decode patch e.g. base64 -d

When you mix up that you have aliases way to much. Bat does not like it.

```
[bat warning]: Binary content from file '/proc/1/cmdline' will not be printed to the terminal (but will be present if the output of 'bat' is piped). You can use 'bat -A' to show the binary file contents.
```
