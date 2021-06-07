From: "c0d33p" <c0d33p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNS3 needs to setcap on ubridge
Date: Mon, 07 Jun 2021 18:13:19 +0000
Message-ID: <102536.c856153778@nixpkgs.nixlore.dev>
In-Reply-To: <102536@nixpkgs.nixlore.dev>
References: <102536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102536#issuecomment-856153778
X-GitHub-Login: c0d33p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> security.wrappers seems to be able to provide this functionality.
> 
> https://github.com/NixOS/nixpkgs/blob/nixos-20.09/nixos/modules/security/wrappers/default.nix
> 
> just got work out how to intergrate this with a running system?

Hi, I'm facing similar problem, as in my local computer I'm unable to run this command:
```bash
sudo setcap cap_net_admin,cap_net_raw=ep /run/current-system/sw/bin/ubridge
```
As it throws:
``` 
Failed to set capabilities on file `/run/current-system/sw/bin/ubridge' (Invalid argument)
```

 I have found this example by @imuli
```nix
security.wrappers.dumpcap = {
  source = "${wireshark}/bin/dumpcap";
  capabilities = "cap_net_raw+p";
  owner = "root";
  group = "wireshark";
  permissions = "u+rx,g+x";
};
```

Dear Imuli, could you please have a look on this issue as well?
Is there a possibility to write a wrapper for ubridge in order to apply the elevated permission for the path above?

EDIT:
I have created this overrideAttr:
```nix
    (gns3-gui.overrideAttrs (oldAttrs: rec {
      security.wrapper.ubridge = {
        source = "${ubridge}/bin/ubridge";
        capabilities = "cap_net_admin,cap_net_raw=ep";
        owner = "root";
        group = "ubridge";
        permission = "u+rx,g+x";
      };
    }))
```

However, it's not possible to run this code.
