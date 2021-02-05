From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vscode-extensions.vadimcn.vscode-lldb: 1.5.3 -> 1.6.1 and refactor
Date: Fri, 05 Feb 2021 17:08:51 +0000
Message-ID: <101179.rc571118386@nixpkgs.nixlore.dev>
In-Reply-To: <101179.patch.c5a82fbadbc7@nixpkgs.nixlore.dev>
References: <101179@nixpkgs.nixlore.dev> <101179.patch.c5a82fbadbc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101179#discussion_r571118386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/vscode-lldb/default.nix b/pkgs/misc/vscode-extensions/vscode-lldb/default.nix
> @@ -1,106 +1,101 @@
> [...]
>    meta = with lib; {
>      description = "A native debugger extension for VSCode based on LLDB";
>      homepage = "https://github.com/vadimcn/vscode-lldb";
>      license = with licenses; [ mit ];
>      maintainers = with maintainers; [ oxalica ];
> -    platforms = platforms.all;
> +    # Build failed on x86_64-darwin.
> +    platforms = [ "x86_64-linux" ];

Build failures should be represented by broken and platforms should be what upstream theoretically supports. There is a darwin release upstream so this should be broken https://github.com/vadimcn/vscode-lldb/releases.

```suggestion
    platforms = platforms.all;
    broken = stdenv.isDarwin;
```
