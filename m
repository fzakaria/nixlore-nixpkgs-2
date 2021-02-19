From: "paulperegud" <paulperegud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bee and bee-clef systemd units contain unpatched paths
Date: Fri, 19 Feb 2021 17:31:38 +0000
Message-ID: <113697.c782222872@nixpkgs.nixlore.dev>
In-Reply-To: <113697@nixpkgs.nixlore.dev>
References: <113697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113697#issuecomment-782222872
X-GitHub-Login: paulperegud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've installed bee and bee-clef via home-manager. This is the newest bee - 0.5.0. This is what I've observed:

```
~/.nix-profile/lib/systemd/system$ ls -la bee-clef.service 
lrwxrwxrwx 1 pepesza pepesza 97 sty  1  1970 bee-clef.service -> /nix/store/j49zg6zkgn4vs494r6vr3qlxxrlcrcc6-home-manager-path/lib/systemd/system/bee-clef.service

$ 
pepesza@logi:~/.nix-profile/lib/systemd/system$ cat bee-clef.service 
[Unit]
Description=Bee Clef
Documentation=https://docs.ethswarm.org
After=network.target

[Service]
NoNewPrivileges=true
User=bee-clef
Group=bee-clef
ExecStart=/usr/bin/bee-clef-service start
ExecStop=/usr/bin/bee-clef-service stop
Restart=on-failure
RestartSec=5s

[Install]
WantedBy=multi-user.target
```
