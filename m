From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network: allow configuring tempaddr for undeclared interfaces
Date: Mon, 12 Apr 2021 19:54:14 +0000
Message-ID: <118037.rc611912224@nixpkgs.nixlore.dev>
In-Reply-To: <118037.patch.4c4ac4bb20aa@nixpkgs.nixlore.dev>
References: <118037@nixpkgs.nixlore.dev> <118037.patch.4c4ac4bb20aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118037#discussion_r611912224
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ipv6.nix b/nixos/tests/ipv6.nix
> @@ -86,6 +87,14 @@ import ./make-test-python.nix ({ pkgs, lib, ...} : {
> [...]
> 
> +      with subtest("disabling privacy extensions by default"):
> +          ip = wait_for_address(client, "eth1", "global")
> +          # Should be an EUI-64 address; while it's possible for ff:fe
> +          # to show up "by chance" in non-EUI-64 addresses too, I
> +          # think it's unlikely enough that we can take that chance.
> +          assert "ff:fe" in ip
> +          print(client.succeed(f"ip r g ::2"))

```suggestion
          print(client.succeed("ip r g ::2"))
```
Interpolation is not needed.
