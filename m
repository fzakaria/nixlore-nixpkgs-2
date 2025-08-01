From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd decryption prompt times out after 90 seconds
Date: Fri, 01 Aug 2025 09:40:18 +0000
Message-ID: <250003.c3143914574@nixpkgs.nixlore.dev>
In-Reply-To: <250003@nixpkgs.nixlore.dev>
References: <250003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250003#issuecomment-3143914574
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hustlerone is your fix still valid?

I just stumbled across this issue again, as my fix:

```nix
  boot = {
    initrd.systemd = {
      enable = true;
      settings.Manager = ''
        DefaultDeviceTimeoutSec=infinity
      '';
    };
  };
```

does not work anymore due to https://github.com/NixOS/nixpkgs/pull/426692

Well, I guess I just have to adjust the config accordingly but fixing this properly would be the better way.

Edit: It has to be an attractionset now:

```nix
  boot = {
    initrd.systemd = {
      enable = true;
      settings.Manager = {
        DefaultDeviceTimeoutSec = "infinity";
      };
    };
  };
```
