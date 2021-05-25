From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] brscan5: init at 1.2.6-0
Date: Tue, 25 May 2021 23:58:35 +0000
Message-ID: <123426.c848351177@nixpkgs.nixlore.dev>
In-Reply-To: <123426@nixpkgs.nixlore.dev>
References: <123426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123426#issuecomment-848351177
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-basing on top of my current-config, using the following snippet:

```nix
{ config, pkgs, ... }:

{
  hardware.sane = {
    enable = true;
    # brscan4.enable = true;

    # brscan4.netDevices = {
    #   livingRoom = { model = "MFC-7860DW"; nodename = "BRW0080927AFBCE"; };
    # };

    brscan5.enable = true;
    brscan5.netDevices = {
      livingRoom = { model = "MFC-7860DW"; nodename = "BRW0080927AFBCE"; };
    };
  };
}
```

I was able to observe the following file system effect:

```bash
$ tree -l /etc/opt/brother/scanner/
/etc/opt/brother/scanner/
├── brscan5 -> /etc/static/opt/brother/scanner/brscan5
│   ├── brsanenetdevice.cfg
│   ├── brscan5.ini
│   └── models
│       ├── brscan5ext_0.ini
│       ├── brscan5ext_1.ini
│       ├── brscan5ext_2.ini
│       ├── brscan5ext_3.ini
│       ├── brscan5ext_4.ini
│       ├── brscan5ext_5.ini
│       ├── brscan5ext_6.ini
│       └── brscan5ext_7.ini
└── models -> /etc/static/opt/brother/scanner/models  [recursive, not followed]

3 directories, 10 files
```

```bash
$ cat /etc/opt/brother/scanner/brscan5/brscan5.ini 
[Support Model]

[ModelTypeName]

[Driver]
Browse=0
SKEYAPP=/opt/brother/scanner/brscan-skey/skey-scanimage

$ cat /etc/opt/brother/scanner/brscan5/brsanenetdevice.cfg 
DEVICE=livingRoom , "MFC-7860DW" , Unknown , NODENAME=BRW0080927AFBCE
```

Which still seems to make sense according to my spec. I would assume `Unknown` to mean that the configuration tool did not find the model I specified. Searching through `/etc/opt/brother/scanner/brscan5/models/*.ini` for my model as expected, I do not find it (as my model is expected to be supported by brscan4, not brscan5). 

Running scanimage, I obtain this:

```bash
$ scanimage -L
Segmentation fault (core dumped)
```

I am not sure if we should worry about the segmentation fault or not. Might have other cause (TBD).
