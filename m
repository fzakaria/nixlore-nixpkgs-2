From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: fix multi-node test
Date: Sat, 29 Oct 2022 04:21:53 +0000
Message-ID: <198316.rc1008630493@nixpkgs.nixlore.dev>
In-Reply-To: <198316.rc1008626453@nixpkgs.nixlore.dev>
References: <198316@nixpkgs.nixlore.dev> <198316.rc1008626453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198316#discussion_r1008630493
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s/multi-node.nix b/nixos/tests/k3s/multi-node.nix
> @@ -142,11 +142,9 @@ import ../make-test-python.nix ({ pkgs, lib, ... }:
> [...]
>  
>        for m in machines:
> -      '' # Fix-Me: Tests fail for 'aarch64-linux' as: "CONFIG_CGROUP_FREEZER: missing (fail)"
> -      + lib.optionalString (!pkgs.stdenv.isAarch64) ''m.succeed("k3s check-config")'' + ''
> -          m.succeed(
> -              "${pauseImage} | k3s ctr image import -"
> -          )
> +          ${ # Fix-Me: Tests fail for 'aarch64-linux' as: "CONFIG_CGROUP_FREEZER: missing (fail)"

@euank A tangent issue, that I'd like your input on, if you don't mind.
Recently metrics-server broke because of port change to 10250 and needs flag `--kubelet-insecure-tls`. But then, whenever I edit/apply the change to metrics-server's deployment resource, the change gets rolled back. I don't know why it rolls back, no message, or anything, any clue?
