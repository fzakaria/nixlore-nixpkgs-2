From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wrappers: make mount have the +s bit.
Date: Sat, 15 Aug 2020 18:46:47 +0000
Message-ID: <95444.rc471023078@nixpkgs.nixlore.dev>
In-Reply-To: <95444.patch.2519e54befed@nixpkgs.nixlore.dev>
References: <95444@nixpkgs.nixlore.dev> <95444.patch.2519e54befed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95444#discussion_r471023078
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/misc.nix b/nixos/tests/misc.nix
> @@ -112,6 +124,22 @@ import ./make-test-python.nix ({ pkgs, ...} : rec {
> [...]
> +          machine.succeed("mkdir -p /user-mount/source")
> +          machine.succeed("touch /user-mount/source/file")
> +          machine.succeed("chmod -R a+Xr /user-mount/source")
> +          machine.succeed("mkdir /user-mount/point")
> +          machine.succeed("chown alice:users /user-mount/point")
> +          machine.succeed("su - alice -c 'mount /user-mount/point'")
> +          machine.succeed("su - alice -c 'ls /user-mount/point/file'")
> +      with subtest("Whether mounting by a user is denied if user is not specified"):

```suggestion
      with subtest("Whether mounting by a user is denied without the `user` option in  fstab"):
```
