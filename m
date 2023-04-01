From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.nar-serve: fix failure
Date: Sat, 01 Apr 2023 21:50:56 +0000
Message-ID: <179492.rc1155183493@nixpkgs.nixlore.dev>
In-Reply-To: <179492.rc909376146@nixpkgs.nixlore.dev>
References: <179492@nixpkgs.nixlore.dev> <179492.rc909376146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179492#discussion_r1155183493
X-GitHub-Login: SuperSandro2000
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

Isn't that a bug in nar-serve rather than this test?
