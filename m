From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: fix multi-node test
Date: Sat, 29 Oct 2022 04:31:39 +0000
Message-ID: <198316.rc1008631623@nixpkgs.nixlore.dev>
In-Reply-To: <198316.rc1008626453@nixpkgs.nixlore.dev>
References: <198316@nixpkgs.nixlore.dev> <198316.rc1008626453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198316#discussion_r1008631623
X-GitHub-Login: euank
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

Opened the replacement PR over here: https://github.com/NixOS/nixpkgs/pull/198390

Regarding the metrics server stuff: k3s has some pre-packages component it automatically applies. You can disable the metrics-server one with the server flag `--disable metrics-server`.

If you don't pass that flag, it writes em to `/var/lib/rancher/k3s/server/manifests/metrics-server`.

There's then a second layer, which is the addon controller that applies em:

```
$ sudo k3s kubectl get addon -n kube-system metrics-server-deployment -o yaml
...
source: /var/lib/rancher/k3s/server/manifests/metrics-server/metrics-server-deployment.yaml
...
```

Which is periodically then applied every 15s via this:

https://github.com/k3s-io/k3s/blob/76729d813b434c3573a67ad5b18429347c13803b/pkg/deploy/controller.go#L82-L98

... It's something like that I think anyway. Deleting the addon, those files, and adding the disable flag should let you manage it as a normal deployment if that's easier for you.
