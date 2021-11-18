From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgmatic: core dump when running systemd service
Date: Thu, 18 Nov 2021 13:01:09 +0000
Message-ID: <146441.c972844356@nixpkgs.nixlore.dev>
In-Reply-To: <146441@nixpkgs.nixlore.dev>
References: <146441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146441#issuecomment-972844356
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the following overlay:
```
  nixpkgs.overlays = [
    (final: prev: {
      borgmatic = prev.borgmatic.overrideAttrs (o: rec{
        postInstall = ''
          mkdir -p $out/lib/systemd/system
          cp sample/systemd/borgmatic.timer $out/lib/systemd/system/
          substitute sample/systemd/borgmatic.service \
                     $out/lib/systemd/system/borgmatic.service \
                     --replace /root/.local/bin/borgmatic $out/bin/borgmatic \
                     --replace systemd-inhibit ${prev.systemd}/bin/systemd-inhibit \
                     --replace sleep ${prev.coreutils}/bin/sleep \
                     --replace SystemCallFilter=@system-service "SystemCallFilter=@system-service
    SystemCallErrorNumber=EPERM"
        '';
      });
    })

  ];
```

Now it runs successfully.
Perhaps a backport would be a good idea!
