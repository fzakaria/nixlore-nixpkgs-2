From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Zig: reword
Date: Tue, 22 Aug 2023 10:18:13 +0000
Message-ID: <250532.rc1301425364@nixpkgs.nixlore.dev>
In-Reply-To: <250532.rc1300827602@nixpkgs.nixlore.dev>
References: <250532@nixpkgs.nixlore.dev> <250532.rc1300827602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250532#discussion_r1301425364
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/hook.nix b/pkgs/development/compilers/zig/hook.nix
> @@ -10,10 +10,13 @@ makeSetupHook {
> [...]
> -        "-Drelease-safe=true -Dcpu=baseline";
> +      let
> +        cpu = "-Dcpu=baseline";
> +        releaseType = if lib.versionAtLeast zig.version "0.11"
> +                      then "-Doptimize=ReleaseSafe"
> +                      else "-Drelease-safe=true";
> +      in
> +        lib.concatStringsSep " " [ cpu releaseType ];

How can it be a mass rebuild if the result is the same?
And it was written as a string before, not as a list.
