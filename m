From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC 140] Simple package paths, part 1a: Checking tool
Date: Fri, 25 Aug 2023 07:22:32 +0000
Message-ID: <250885.rc1305286337@nixpkgs.nixlore.dev>
In-Reply-To: <250885.r1595087574@nixpkgs.nixlore.dev>
References: <250885@nixpkgs.nixlore.dev> <250885.r1595087574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250885#discussion_r1305286337
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/by-name/README.md b/pkgs/test/by-name/README.md
> @@ -0,0 +1,76 @@
> [...]
> +This is ensured by having it be added to the `unstable` jobset description in [`pkgs/top-level/release.nix`](../../top-level/release.nix);
> +
> +This allows CI to always fetch the prebuilt program from the `nixpkgs-unstable` channel and execute it for PR's, with these benefits:
> +- It allows the source code for the tool to be checked into Nixpkgs.
> +  This makes contributions easier and hints that the tool is not intended for third-party use.
> +- It allows CI to check PR's even if they cause mass rebuilds.
> +- It improves security, since we don't have to build potentially untrusted code from PRs.
> +- The tool only needs a very minimal Nix evaluation at runtime, which can works with [readonly-mode](https://nixos.org/manual/nix/stable/command-ref/opt-common.html#opt-readonly-mode) and [restrict-eval](https://nixos.org/manual/nix/stable/command-ref/conf-file.html#conf-restrict-eval).

```suggestion
- The tool only needs a very minimal Nix evaluation at runtime, which can work with [readonly-mode](https://nixos.org/manual/nix/stable/command-ref/opt-common.html#opt-readonly-mode) and [restrict-eval](https://nixos.org/manual/nix/stable/command-ref/conf-file.html#conf-restrict-eval).
```
