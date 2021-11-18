From: "imlonghao" <imlonghao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgmatic: core dump when running systemd service
Date: Thu, 18 Nov 2021 11:50:53 +0000
Message-ID: <146441.c972794620@nixpkgs.nixlore.dev>
In-Reply-To: <146441@nixpkgs.nixlore.dev>
References: <146441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146441#issuecomment-972794620
X-GitHub-Login: imlonghao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd service file from borgmatic 1.5.12 is missing `SystemCallErrorNumber=EPERM` line, which is added in 1.5.13 https://github.com/borgmatic-collective/borgmatic/commit/8fde19a7dce251207f6e6d3b3aa4a25f65d0fd9b

The service works for me by adding the line to the services file, see the overlays below

```
final: prev: {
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
}
```

borgmatic in unstable channel is 1.5.18 works for me, too.

Maybe I need to backport borgmatic 1.5.18 to 21.05 channel?
