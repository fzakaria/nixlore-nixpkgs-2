From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] network-manager: 1.26.0 -> 1.26.6
Date: Fri, 19 Mar 2021 20:34:17 +0000
Message-ID: <115414.c803110216@nixpkgs.nixlore.dev>
In-Reply-To: <115414@nixpkgs.nixlore.dev>
References: <115414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115414#issuecomment-803110216
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, after updating my nixos-20.09 systems this week, I'm getting this after every nixos-rebuild:
```
warning: the following units failed: NetworkManager-wait-online.service

● NetworkManager-wait-online.service - Network Manager Wait Online
     Loaded: loaded (/nix/store/56sbzwhw80vjqqbnd18n2n2bs8i44fvv-network-manager-1.26.6/etc/systemd/system/NetworkManager-wait-online.service; enabled; vendor preset: enabled)
    Drop-In: /nix/store/6rnlq61s3sv0j2mbl0n90s98s2na9s0n-system-units/NetworkManager-wait-online.service.d
             └─overrides.conf
     Active: failed (Result: exit-code) since Fri 2021-03-19 12:57:26 PDT; 26ms ago
       Docs: man:nm-online(1)
    Process: 3545 ExecStart=/nix/store/56sbzwhw80vjqqbnd18n2n2bs8i44fvv-network-manager-1.26.6/bin/nm-online -s -q (code=exited, status=1/FAILURE)
   Main PID: 3545 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 21ms
```
(after a 30 second sleep).

It seems like it might be related to this update.
