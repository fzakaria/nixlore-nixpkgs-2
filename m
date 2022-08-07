From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/hadoop: init HBase submodule
Date: Sun, 07 Aug 2022 18:02:57 +0000
Message-ID: <171949.rc939702879@nixpkgs.nixlore.dev>
In-Reply-To: <171949.patch.0cd4c3e4c202@nixpkgs.nixlore.dev>
References: <171949@nixpkgs.nixlore.dev> <171949.patch.0cd4c3e4c202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171949#discussion_r939702879
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hadoop/hbase.nix b/nixos/tests/hadoop/hbase.nix
> @@ -0,0 +1,84 @@
> [...]
> +    };
> +    defOpts = {
> +      enable = true;
> +      openFirewall = true;
> +    };
> +    zookeeperQuorum = "zookeeper";
> +    in {
> +    zookeeper = { ... }: {

please at least indent the contents of this block for readability. even better would be to use what seems to be the common let pattern:
```nix
nodes = 
  let
    # ...
  in
  {
    # ...
  }
```
