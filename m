From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing-python: Avoid infinite recursion in node definitions
Date: Tue, 09 Nov 2021 12:15:28 +0000
Message-ID: <144110.rc745560136@nixpkgs.nixlore.dev>
In-Reply-To: <144110.patch.339bc4bed4f5@nixpkgs.nixlore.dev>
References: <144110@nixpkgs.nixlore.dev> <144110.patch.339bc4bed4f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144110#discussion_r745560136
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -207,14 +199,16 @@ rec {
> [...]
> -            if lib.isFunction testScript
> -            then testScript { nodes = nodes qemu_pkg; }
> -            else testScript;
> +      # Instantiates test script with nodes, if it's a function (contract)
> +      mkTestScript = qemu_pkg:
> +        # Call the test script with the computed nodes.
> +        if lib.isFunction testScript
> +        then testScript { nodes = nodes qemu_pkg false; }

```suggestion
        # To avoid an infinite recursion (nodes -> testScript -> nodes), we force disable
        # the effect of config.virtualisation.useNixStoreImage, so `testScript -> nodes`
        # becomes `testScript -> nodes2` where `nodes2` does not reference the `testScript`.
        then testScript { nodes = nodes qemu_pkg false; }
```
