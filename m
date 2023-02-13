From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: test all versions
Date: Mon, 13 Feb 2023 12:33:55 +0000
Message-ID: <215482.rc1104410183@nixpkgs.nixlore.dev>
In-Reply-To: <215482.rc1103631313@nixpkgs.nixlore.dev>
References: <215482@nixpkgs.nixlore.dev> <215482.rc1103631313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215482#discussion_r1104410183
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s/default.nix b/nixos/tests/k3s/default.nix
> @@ -1,9 +1,21 @@
> [...]
> +    inherit (pkgs)
> +      k3s
> +      k3s_1_23
> +      k3s_1_24
> +      k3s_1_25
> +      k3s_1_26
> +      ;
> +  };

@SuperSandro2000 Is it okay doing dynamic evaluation, like this:
```
  allK3s =
    let k3sDir = builtins.readDir ../../../pkgs/applications/networking/cluster/k3s; in
    lib.attrsets.mapAttrs' (name: _value: {
      name = "k3s_${name}";
      value = lib.attrsets.getAttrFromPath [ "k3s_${name}" ] pkgs;
    }) k3sDir;
```
?
