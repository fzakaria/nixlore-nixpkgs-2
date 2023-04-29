From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bootspec: adopt the merged RFC-0125
Date: Sat, 29 Apr 2023 00:32:43 +0000
Message-ID: <224489.rc1180893979@nixpkgs.nixlore.dev>
In-Reply-To: <224489.patch.29533cdf4939@nixpkgs.nixlore.dev>
References: <224489@nixpkgs.nixlore.dev> <224489.patch.29533cdf4939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224489#discussion_r1180893979
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bootspec.nix b/nixos/tests/bootspec.nix
> @@ -136,10 +136,10 @@ in
> [...]
>        machine.succeed("test -e /run/current-system/specialisation/something/boot.json")
>  
> -      sp_in_parent = json.loads(machine.succeed("jq -r '.v1.specialisation.something' /run/current-system/boot.json"))
> +      sp_in_parent = json.loads(machine.succeed("jq -r '.\"org.nixos.specialisation.v1\".something' /run/current-system/boot.json"))
>        sp_in_fs = json.loads(machine.succeed("cat /run/current-system/specialisation/something/boot.json"))
>  
> -      assert sp_in_parent == sp_in_fs['v1'], "Bootspecs of the same specialisation are different!"
> +      assert sp_in_parent == sp_in_fs['org.nixos.bootspec.v1'], "Bootspecs of the same specialisation are different!"

```suggestion
      assert sp_in_parent['org.nixos.bootspec.v1'] == sp_in_fs['org.nixos.bootspec.v1'], "Bootspecs of the same specialisation are different!"
```

The specialisation test fails without this.
