From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add a simple builder for merging self-contained NixOS modules
Date: Thu, 11 Nov 2021 16:28:25 +0000
Message-ID: <145507.rc747645388@nixpkgs.nixlore.dev>
In-Reply-To: <145507.patch.dab9defd7df8@nixpkgs.nixlore.dev>
References: <145507@nixpkgs.nixlore.dev> <145507.patch.dab9defd7df8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145507#discussion_r747645388
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/merge-nixos-modules/tests.nix b/pkgs/build-support/merge-nixos-modules/tests.nix
> @@ -0,0 +1,51 @@
> [...]
> +    }
> +  '';
> +in
> +{
> +  none = pkgs.mergeNixOSModules {
> +    name = "merge-none.nix";
> +    moduleFiles = [ ];
> +  };

```
$ nix-build ./pkgs/build-support/merge-nixos-modules/tests.nix -A none         
this derivation will be built:
  /nix/store/f85pxpjgflz8cmd8ffn2j2cak6z5vsji-merge-none.nix.drv
building '/nix/store/f85pxpjgflz8cmd8ffn2j2cak6z5vsji-merge-none.nix.drv'...
Validating the input configuration files before merging...
Formatting the merged configuration file...
/nix/store/ivqdpvbzh43brnsqcq45aqzvkqz0dvxj-merge-none.nix
1 / 1 have been reformatted
Validating file /nix/store/ivqdpvbzh43brnsqcq45aqzvkqz0dvxj-merge-none.nix...
....Ok.
/nix/store/ivqdpvbzh43brnsqcq45aqzvkqz0dvxj-merge-none.nix
```

```nix
{
  imports = [
  ];
}
```
