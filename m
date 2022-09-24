From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portableService: tooling to create portable service images
Date: Sat, 24 Sep 2022 00:34:30 +0000
Message-ID: <161278.rc979129482@nixpkgs.nixlore.dev>
In-Reply-To: <161278.rc959434193@nixpkgs.nixlore.dev>
References: <161278@nixpkgs.nixlore.dev> <161278.rc959434193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161278#discussion_r979129482
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/portable-service/default.nix b/pkgs/build-support/portable-service/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +        # empty files to mount over with host's version
> +        touch $out/etc/resolv.conf $out/etc/machine-id
> +
> +        # required for portable services
> +        cp ${os-release} $out/etc/os-release
> +      ''
> +      # units **must** be copied to /etc/systemd/system/
> +      + (lib.concatMapStringsSep "\n" (u: "cp ${u} $out/etc/systemd/system/${u.name};") units)

I think @RaitoBezarius means this:

```
      buildCommand = ''
        # scaffold a file system layout
        mkdir -p $out/etc/systemd/system $out/proc $out/sys $out/dev $out/run \
                 $out/tmp $out/var/tmp $out/var/lib $out/var/cache $out/var/log
        # empty files to mount over with host's version
        touch $out/etc/resolv.conf $out/etc/machine-id
        # required for portable services
        cp ${os-release} $out/etc/os-release

        # units **must** be copied to /etc/systemd/system/
        ${lib.concatMapStringsSep "\n" (u: "cp ${u} $out/etc/systemd/system/${u.name};") units}
```

I don't think it really matters one way or the other.
