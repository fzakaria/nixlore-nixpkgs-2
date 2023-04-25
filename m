From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTest: remove hostname limitations
Date: Tue, 25 Apr 2023 10:25:13 +0000
Message-ID: <228111.rc1176317254@nixpkgs.nixlore.dev>
In-Reply-To: <228111.patch.e207f4a116a6@nixpkgs.nixlore.dev>
References: <228111@nixpkgs.nixlore.dev> <228111.patch.e207f4a116a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228111#discussion_r1176317254
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-test-driver/node-name.nix b/nixos/tests/nixos-test-driver/node-name.nix
> @@ -0,0 +1,33 @@
> [...]
> +      ok.succeed("true")
> +      one_two.succeed("true")
> +      a_b.succeed("true")
> +
> +    with subtest("hostname is derived from the node name"):
> +      ok.succeed("hostname | tee /dev/stderr | grep '^ok$'")
> +      one_two.succeed("hostname | tee /dev/stderr | grep '^onetwo$'")
> +      a_b.succeed("hostname | tee /dev/stderr | grep '^a-b$'")

I've taken the liberty to add tests. I think `onetwo` is a bit weird, but not a change behavior.
