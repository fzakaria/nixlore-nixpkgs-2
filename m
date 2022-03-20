From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pleroma: wrap pleroma_ctl with RELEASE_COOKIE
Date: Sun, 20 Mar 2022 11:37:45 +0000
Message-ID: <164398.c1073231977@nixpkgs.nixlore.dev>
In-Reply-To: <164398@nixpkgs.nixlore.dev>
References: <164398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164398#issuecomment-1073231977
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pleroma fails to start with this change:

```
[yuka@yaya:~]$ sudo systemctl status pleroma
× pleroma.service - Pleroma social network
     Loaded: loaded (/etc/systemd/system/pleroma.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Sun 2022-03-20 12:36:32 CET; 51s ago
    Process: 377195 ExecStartPre=/nix/store/s47m7p3mx9pdibkyzdn4sjx9qph7irk8-pleromaStartPre/bin/pleromaStartPre (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 39ms

Mar 20 12:36:32 yaya systemd[1]: Starting Pleroma social network...
Mar 20 12:36:32 yaya pleromaStartPre[377195]: Creating cookie file
Mar 20 12:36:32 yaya pleromaStartPre[377215]: 16+0 records in
Mar 20 12:36:32 yaya pleromaStartPre[377215]: 16+0 records out
Mar 20 12:36:32 yaya pleromaStartPre[377215]: 16 bytes copied, 6.3223e-05 s, 253 kB/s
Mar 20 12:36:32 yaya pleromaStartPre[377246]: cat: /nix/store/xflkbv6cks96r5nq34d45g7mh97v3ykr-pleroma-2.4.2/releases/COOKIE: No such file or directory
Mar 20 12:36:32 yaya systemd[1]: pleroma.service: Control process exited, code=exited, status=1/FAILURE
Mar 20 12:36:32 yaya systemd[1]: pleroma.service: Failed with result 'exit-code'.
Mar 20 12:36:32 yaya systemd[1]: Failed to start Pleroma social network.

[yuka@yaya:~]$ 
```
