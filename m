From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Verible: compile on Linux and Darwin.
Date: Sun, 05 Feb 2023 22:44:24 +0000
Message-ID: <214797.rc1096822303@nixpkgs.nixlore.dev>
In-Reply-To: <214797.rc1096815084@nixpkgs.nixlore.dev>
References: <214797@nixpkgs.nixlore.dev> <214797.rc1096815084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214797#discussion_r1096822303
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/verible/default.nix b/pkgs/development/tools/language-servers/verible/default.nix
> @@ -49,7 +49,9 @@ buildBazelPackage rec {
>      # of the output derivation ? Is there a more robust way to do this ?
>      # (Hashes extracted from the ofborg build logs)
>      sha256 = {
> +      aarch64-darwin = "sha256-dYJoae3+u+gpULHS8nteFzzL974cVJ+cJzeG/Dz2HaQ=";
>        aarch64-linux = "sha256-dYJoae3+u+gpULHS8nteFzzL974cVJ+cJzeG/Dz2HaQ=";
> +      x86_64-darwin = "sha256-Jd99+nhqgZ2Gwd78eyXfnSSfbl8C3hoWkiUnzJG1jqM=";
>        x86_64-linux = "sha256-Jd99+nhqgZ2Gwd78eyXfnSSfbl8C3hoWkiUnzJG1jqM=";

I am not sure, but you're right, it does look like only the architecture is influencing the hash as the derivation worked up to that point (the compile failed afterwards).

The objective of this change is foremost to get Darwin to compile (which it does not quite yet, which seems to be a bazel issue), then I might simplify that to extract the arch first and make the hashes depend on the arch. One step at a time: Initially I only want to change the minimum to introduce Darwin.

What is the best way to get the architecture ? I am thinking of something like
```
  arch = lib.elemAt (lib.splitString "-" stdenv.hostPlatform.system) 0;
```
