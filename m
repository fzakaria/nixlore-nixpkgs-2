From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uasm: fix compilation on darwin; _7zz: cross-compilation fixes
Date: Tue, 19 Apr 2022 12:04:09 +0000
Message-ID: <169232.rc852975886@nixpkgs.nixlore.dev>
In-Reply-To: <169232.rc852962365@nixpkgs.nixlore.dev>
References: <169232@nixpkgs.nixlore.dev> <169232.rc852962365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169232#discussion_r852975886
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/7zz/default.nix b/pkgs/tools/archivers/7zz/default.nix
> @@ -2,23 +2,27 @@
>  , lib
>  , fetchurl
>  
> +  # Only used for x86/x86_64

It is very unlikely that this will ever change though. `uasm` only builds x86 and x86_64 assembly, and upstream said they're not interested of adding any new backends.

Also, even if `uasm` added support for, say, `aarch64`, I don't think `7zz` would switch to it since they already wrote the code in `.S` format.
