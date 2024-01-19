From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] nixos/systemd: don't require network-online.target for multi-user.target
Date: Fri, 19 Jan 2024 01:44:51 +0000
Message-ID: <258680.rc1458182573@nixpkgs.nixlore.dev>
In-Reply-To: <258680.patch.426d5046b586@nixpkgs.nixlore.dev>
References: <258680@nixpkgs.nixlore.dev> <258680.patch.426d5046b586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258680#discussion_r1458182573
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/babeld.nix b/nixos/tests/babeld.nix
> @@ -120,6 +120,9 @@ import ./make-test-python.nix ({ pkgs, lib, ...} : {
> [...]
>        start_all()
>  
> +      client.systemctl("start network-online.target")
> +      local_router.systemctl("start network-online.target")
> +      remote_router.systemctl("start network-online.target")
>        client.wait_for_unit("network-online.target")
>        local_router.wait_for_unit("network-online.target")
>        remote_router.wait_for_unit("network-online.target")

Waiting for `network-online.target` is entirely redundant here, since the test waits for routing to converge further down.

```suggestion
```
