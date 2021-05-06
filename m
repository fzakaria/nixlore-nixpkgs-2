From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-utilities: version test
Date: Thu, 06 May 2021 08:44:03 +0000
Message-ID: <121896.rc627204424@nixpkgs.nixlore.dev>
In-Reply-To: <121896.rc627202427@nixpkgs.nixlore.dev>
References: <121896@nixpkgs.nixlore.dev> <121896.rc627202427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121896#discussion_r627204424
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/test-utilities.nix b/pkgs/build-support/test-utilities.nix
> @@ -0,0 +1,8 @@
> +{ runCommand }:
> +
> +{
> +    testVersion = command: args: version: runCommand "test-version" { meta.timeout = 3; } ''

Also, some programs take an inappropriate amount of time to fully initialize, even if they only show the help or version text.
This happens with JVM apps, but I've seen other programs start slow for `--help`.
