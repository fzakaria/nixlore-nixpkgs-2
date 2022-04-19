From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uasm: fix compilation on darwin; _7zz: cross-compilation fixes
Date: Tue, 19 Apr 2022 08:46:41 +0000
Message-ID: <169232.rc852768757@nixpkgs.nixlore.dev>
In-Reply-To: <169232.rc852732888@nixpkgs.nixlore.dev>
References: <169232@nixpkgs.nixlore.dev> <169232.rc852732888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169232#discussion_r852768757
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -2,23 +2,27 @@
> [...]
> -    }.${system} or
> -      (builtins.trace "7zz's ASM optimizations not available for `${system}`. Building without optimizations." "");
> +  platformSuffix = {
> +    aarch64-linux = "_arm64";
> +    i686-linux = "_x86";
> +    x86_64-linux = "_x64";
> +  }.${system} or
> +    (builtins.trace "`platformSuffix` not available for `${system}.` Making a generic `7zz` build." "");

ok cool so `USE_ASM` is general and `useUasm` is for using `usam`

:+1:
