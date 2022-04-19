From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uasm: fix compilation on darwin; _7zz: cross-compilation fixes
Date: Tue, 19 Apr 2022 08:16:34 +0000
Message-ID: <169232.rc852732888@nixpkgs.nixlore.dev>
In-Reply-To: <169232.patch.21a40059dd8d@nixpkgs.nixlore.dev>
References: <169232@nixpkgs.nixlore.dev> <169232.patch.21a40059dd8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169232#discussion_r852732888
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

Is this clarification in the wording because the generic build can have ASM optimizations too?
The profile specific make files do have `USE_ASM=1`. If we want the makefiles to be detached from whether we use ASM or not we probably want to control `USE_ASM` based on `useUasm`
