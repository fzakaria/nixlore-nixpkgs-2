From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirtd.service is restarted when activating the system config?
Date: Thu, 09 Jul 2020 04:54:34 +0000
Message-ID: <92764.c655899203@nixpkgs.nixlore.dev>
In-Reply-To: <92764@nixpkgs.nixlore.dev>
References: <92764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92764#issuecomment-655899203
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unit should want to not restart:
```
    systemd.services.libvirtd = {
      ...
      serviceConfig = {
        Type = "notify";
        KillMode = "process"; # when stopping, leave the VMs alone
        Restart = "no";
      };
      restartIfChanged = false;
```
