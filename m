From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Zig: reword
Date: Tue, 22 Aug 2023 02:11:08 +0000
Message-ID: <250532.rc1300827844@nixpkgs.nixlore.dev>
In-Reply-To: <250532.patch.94af7c3597bd@nixpkgs.nixlore.dev>
References: <250532@nixpkgs.nixlore.dev> <250532.patch.94af7c3597bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250532#discussion_r1300827844
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/hook.nix b/pkgs/development/compilers/zig/hook.nix
> @@ -10,10 +10,13 @@ makeSetupHook {
> [...]
> -        "-Doptimize=ReleaseSafe -Dcpu=baseline"
> -      else
> -        "-Drelease-safe=true -Dcpu=baseline";
> +      let
> +        cpu = "-Dcpu=baseline";
> +        releaseType = if lib.versionAtLeast zig.version "0.11"
> +                      then "-Doptimize=ReleaseSafe"
> +                      else "-Drelease-safe=true";

```suggestion
        releaseType =
          if lib.versionAtLeast zig.version "0.11" then
            "-Doptimize=ReleaseSafe"
          else
            "-Drelease-safe=true";
```
