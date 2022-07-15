From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-zfs: init at 2.0
Date: Fri, 15 Jul 2022 21:54:08 +0000
Message-ID: <181596.rc922539569@nixpkgs.nixlore.dev>
In-Reply-To: <181596.patch.d4a98a764959@nixpkgs.nixlore.dev>
References: <181596@nixpkgs.nixlore.dev> <181596.patch.d4a98a764959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181596#discussion_r922539569
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/nagios/plugins/zfs.nix b/pkgs/servers/monitoring/nagios/plugins/zfs.nix
> @@ -0,0 +1,43 @@
> [...]
> +                       --replace /usr/bin/python3 ${python3}/bin/python \
> +                       --replace /usr/bin/sudo ${sudo}/bin/sudo \
> +                       --replace /sbin/zpool ${zfs}/bin/zpool \
> +                       --replace /sbin/zfs ${zfs}/bin/zfs
> +     install -D -m 755 ${n}.py $out/bin/${n}
> +
> +     runHook preInstall
> +    '';

```suggestion
  installPhase = ''
    runHook preInstall

    substituteInPlace ${pname}.py \
      --replace /usr/bin/python3 ${python3}/bin/python \
      --replace /usr/bin/sudo ${sudo}/bin/sudo \
      --replace /sbin/zpool ${zfs}/bin/zpool \
      --replace /sbin/zfs ${zfs}/bin/zfs
    install -Dm755 ${pname}.py $out/bin/${pname}

    runHook postInstall
  '';
```
