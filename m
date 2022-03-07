From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbd: add nbd service and test
Date: Mon, 07 Mar 2022 22:21:56 +0000
Message-ID: <163009.rc821153389@nixpkgs.nixlore.dev>
In-Reply-To: <163009.patch.252f20aaa274@nixpkgs.nixlore.dev>
References: <163009@nixpkgs.nixlore.dev> <163009.patch.252f20aaa274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163009#discussion_r821153389
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nbd.nix b/nixos/tests/nbd.nix
> @@ -0,0 +1,58 @@
> [...]
> +      client.succeed(f"echo '{testString}' | dd of=/dev/nbd0 conv=notrunc")
> +      client.succeed("nbd-client -d /dev/nbd0")
> +
> +      # Server: Check that the string written by the client is indeed in the file
> +      foundString = server.succeed(f"dd status=none if=/root/vault5.disk count={len(testString)}")[:len(testString)]
> +      if foundString != testString:
> +         raise Exception(f"Read the wrong string from nbd disk. Expected: '{testString}'. Found: '{foundString}'")
> +      print("Test passed")

```suggestion
```
the test completing is sufficient :) if it doesn't pass nix will report an error anyway.
