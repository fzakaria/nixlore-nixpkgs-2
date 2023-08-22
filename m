From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig: follow up to #250532
Date: Tue, 22 Aug 2023 13:25:42 +0000
Message-ID: <250653.rc1301646422@nixpkgs.nixlore.dev>
In-Reply-To: <250653.patch.e98137a0a058@nixpkgs.nixlore.dev>
References: <250653@nixpkgs.nixlore.dev> <250653.patch.e98137a0a058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250653#discussion_r1301646422
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/hook.nix b/pkgs/development/compilers/zig/hook.nix
> @@ -11,12 +11,13 @@ makeSetupHook {
> [...]
> -        releaseType = if lib.versionAtLeast zig.version "0.11"
> -                      then "-Doptimize=ReleaseSafe"
> -                      else "-Drelease-safe=true";
> +        releaseType =
> +          if lib.versionAtLeast zig.version "0.11" then
> +            "-Doptimize=ReleaseSafe"
> +          else
> +            "-Drelease-safe=true";

More lines, same or less clarity. Looks nice!
