From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin-builder: use port 31022 by default
Date: Tue, 04 Jul 2023 19:01:36 +0000
Message-ID: <236389.rc1252293530@nixpkgs.nixlore.dev>
In-Reply-To: <236389.patch.edef4868982e@nixpkgs.nixlore.dev>
References: <236389@nixpkgs.nixlore.dev> <236389.patch.edef4868982e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236389#discussion_r1252293530
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/darwin-builder.section.md b/doc/builders/special/darwin-builder.section.md
> @@ -1,11 +1,10 @@
> [...]
> -`darwin.builder` provides a way to bootstrap a Linux builder on a macOS machine.
> +`darwin.linux-builder` provides a way to bootstrap a Linux builder on a macOS machine.
>  
>  This requires macOS version 12.4 or later.
>  
> -This also requires that port 22 on your machine is free (since Nix does not
> -permit specifying a non-default SSH port for builders).
> +The builder runs on host port 31022 by default, you can change it by overriding `virtualisation.darwin-builder.hostPort`.

```suggestion
The builder runs on host port 31022 by default.
You can change it by overriding `virtualisation.darwin-builder.hostPort`.
See the [example](#ex-darwin-linux-builder-flake).
```

We try to do one sentence per line. A single newline is not rendered as a line break.

Also down below (can't make a proper suggestion because it's not touched)

```diff
-## Example flake usage
+## Example flake usage {#ex-darwin-linux-builder-flake}
```
