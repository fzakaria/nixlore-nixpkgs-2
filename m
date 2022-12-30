From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: minor code tweaks
Date: Fri, 30 Dec 2022 06:51:22 +0000
Message-ID: <208323.rc1059263859@nixpkgs.nixlore.dev>
In-Reply-To: <208323.patch.fef9d11967bd@nixpkgs.nixlore.dev>
References: <208323@nixpkgs.nixlore.dev> <208323.patch.fef9d11967bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208323#discussion_r1059263859
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fzf/default.nix b/pkgs/tools/misc/fzf/default.nix
> @@ -16,8 +16,7 @@ let
>    # so that using the shell completion (ctrl+r, etc) doesn't result in ugly
>    # warnings on non-nixos machines
>    ourPerl = if stdenv.isDarwin then perl else (
> -    pkgs.writers.writeBashBin "perl" ''
> -      #!${pkgs.runtimeShell}
> +    writeShellScript "perl" ''

Sorry, I didn't actually test `writeShellScript` before suggesting it.
```suggestion
    writeShellScriptBin "perl" ''
```
