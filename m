From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd-nspawn: NixOS conf only allows to map a single port
Date: Fri, 02 Sep 2022 22:19:36 +0000
Message-ID: <189506.c1235935943@nixpkgs.nixlore.dev>
In-Reply-To: <189506@nixpkgs.nixlore.dev>
References: <189506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189506#issuecomment-1235935943
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If someone has the same issue, here's my solution:
```nix
  #systemd.nspawn."ubuntu" = {
  #  enable = true;
  #  # wantedBy = [ "multi-user.target" ]; # doesn't work https://github.com/NixOS/nixpkgs/issues/189499
  #};
  environment.etc."systemd/nspawn/ubuntu.nspawn".text= ''
    [Exec]
    Hostname=ubuntu

    [Network]
    Port=222:22
    Port=2379
    Port=20160
    Port=4000
    Port=9090
    Port=3000
  '';
  # systemd.services."systemd-nspawn@ubuntu".restartTriggers = [ config.environment.etc."systemd/nspawn/ubuntu.nspawn".source ]; # FIXME breaks the conf because it doesn't understand templates
  systemd.targets.machines.wants = [ "systemd-nspawn@ubuntu.service" ];
  systemd.targets.multi-user.wants = [ "machines.target" ];
```

It completely bypasses NixOS' handling of nspawn and write files manually. It doesn't trigger a restart when the conf changes but it also doesn't do it in the NixOS module anyway.
