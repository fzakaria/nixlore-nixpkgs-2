From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] hadoop: add aarch64 support
Date: Tue, 08 Feb 2022 21:47:51 +0000
Message-ID: <158613.rc802086921@nixpkgs.nixlore.dev>
In-Reply-To: <158613.rc802085204@nixpkgs.nixlore.dev>
References: <158613@nixpkgs.nixlore.dev> <158613.rc802085204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158613#discussion_r802086921
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
> @@ -1,23 +1,45 @@
> [...]
> +      platformUrlSuffix =
> +        if stdenv.isx86_64 && (stdenv.isLinux || stdenv.isDarwin)
> +        then ""
> +        else
> +          if stdenv.isAarch64 && (stdenv.isLinux || stdenv.isDarwin)
> +          then "-aarch64"
> +          else throw "Hadoop does not currently support ${stdenv.system}.";
> +    in

```
[13:26:04] jon@nixos ~/projects/nixpkgs (staging-next)
$ nix-instantiate -A hadoop
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/smsf7vdmscgj1fqdvc7b14fw186pn7kn-hadoop-3.3.1.drv
[13:47:28] jon@nixos ~/projects/nixpkgs (staging-next)
$ nix show-derivation /nix/store/smsf7vdmscgj1fqdvc7b14fw186pn7kn-hadoop-3.3.1.drv | grep system
    "system": "x86_64-linux",
      "system": "x86_64-linux",
````
