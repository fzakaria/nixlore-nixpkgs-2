From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: use testVersion utility
Date: Sun, 15 Aug 2021 00:38:36 +0000
Message-ID: <133905.rc689009439@nixpkgs.nixlore.dev>
In-Reply-To: <133905.patch.1a604de2e7d7@nixpkgs.nixlore.dev>
References: <133905@nixpkgs.nixlore.dev> <133905.patch.1a604de2e7d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133905#discussion_r689009439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -616,7 +616,7 @@ rec {
>        command ? "${package.meta.mainProgram or package.pname or package.name} --version",
>        version ? package.version,
>      }: runCommand "test-version" { nativeBuildInputs = [ package ]; meta.timeout = 60; } ''
> -      ${command} | grep -Fw ${version}
> +      ${command} &>/dev/stdout | grep -Fw ${version}

```suggestion
      ${command} |& grep -Fw ${version}
```
