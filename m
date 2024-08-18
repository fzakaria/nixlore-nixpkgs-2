From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc-container: Why is "LoadCredential=" overwritten
Date: Sun, 18 Aug 2024 20:52:34 +0000
Message-ID: <260670.c2295386608@nixpkgs.nixlore.dev>
In-Reply-To: <260670@nixpkgs.nixlore.dev>
References: <260670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260670#issuecomment-2295386608
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out this file ending up in `/run` makes it a right nuisance to override. I'm a bit of a nix newbie and have ended up with the following - I'd be surprised if there wasn't a better way, but if anyone else is desperate..
```
systemd.generators.lxc-override = pkgs.writeShellApplication {
    name = "lxc-override-generator";
    runtimeInputs = [ pkgs.coreutils ];
    text = ''
      DIR=/run/systemd/system/buildbot-worker.service.d
      mkdir -p $DIR
      cat >/$DIR/zzz-lxc-service.conf <<EOF
      [Service]
      ProcSubset=all
      ProtectProc=default
      ProtectControlGroups=no
      ProtectKernelTunables=no
      NoNewPrivileges=no
      #LoadCredential=
      PrivateNetwork=no
      EOF
    '';
  } + "/bin/lxc-override-generator";
```
