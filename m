From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.nar-serve: fix failure
Date: Fri, 17 Feb 2023 17:24:51 +0000
Message-ID: <179492.rc1110113108@nixpkgs.nixlore.dev>
In-Reply-To: <179492.rc909376146@nixpkgs.nixlore.dev>
References: <179492@nixpkgs.nixlore.dev> <179492.rc909376146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179492#discussion_r1110113108
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nar-serve.nix b/nixos/tests/nar-serve.nix
> @@ -41,7 +42,7 @@ import ./make-test-python.nix (
>        drvHash = drvName.split("-")[0]
>        server.wait_for_unit("nar-serve.service")
>        server.succeed(
> -          "curl -o hello -f http://localhost:8383/nix/store/{}/bin/hello".format(drvHash)
> +          "curl -o hello -f http://localhost:8383/{}/bin/hello".format(drvHash)

You'd want the first one to work though, because with it, things like documentation with absolute path links just work.
In a web context `href="/nix/store/.../index.html"` leads to that url pattern.

I think around the Nix 2.4 release sort of time frame Nix's internal store path representation dropped the storeDir part, so perhaps this regression is a remnant of that change?
