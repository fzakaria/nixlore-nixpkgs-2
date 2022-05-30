From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atop: 2.6.0 -> 2.7.1
Date: Mon, 30 May 2022 23:59:31 +0000
Message-ID: <175180.c1141546487@nixpkgs.nixlore.dev>
In-Reply-To: <175180@nixpkgs.nixlore.dev>
References: <175180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175180#issuecomment-1141546487
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke atop:
```
warning: the following units failed: atop.service

× atop.service - Atop advanced performance monitor
     Loaded: loaded (/etc/systemd/system/atop.service; enabled; vendor preset: enabled)
    Drop-In: /nix/store/zkg2vd19x5qszcxg35n5x4hs3qlqvkh5-system-units/atop.service.d
             └─overrides.conf
     Active: failed (Result: exit-code) since Tue 2022-05-31 01:49:25 EET; 7s ago
       Docs: man:atop(1)
    Process: 2269692 ExecStartPre=/bin/sh -c test -n "$LOGINTERVAL" -a "$LOGINTERVAL" -eq "$LOGINTERVAL" (code=exited, status=0/SUCCESS)
    Process: 2269701 ExecStartPre=/bin/sh -c test -n "$LOGGENERATIONS" -a "$LOGGENERATIONS" -eq "$LOGGENERATIONS" (code=exited, status=0/SUCCESS)
    Process: 2269706 ExecStartPre=/bin/sh -c mkdir -p "${LOGPATH}" (code=exited, status=0/SUCCESS)
    Process: 2269709 ExecStart=/bin/sh -c exec /nix/store/xw1c290l0h1y14i0im2nxqdb4i5sjkqj-atop-2.7.1/bin/atop ${LOGOPTS} -w "${LOGPATH}/atop_$(date +%Y%m%d)" ${LOGINTERVAL} (code=exited, status=7)
    Process: 2269710 ExecStartPost=/nix/store/6ib6hn9fq8mgkdq2nq5f7kz050p49rp2-findutils-4.9.0/bin/find ${LOGPATH} -name atop_* -mtime +${LOGGENERATIONS} -exec rm -v {} ; (code=exited, status=0/SUCCESS)
   Main PID: 2269709 (code=exited, status=7)
         IP: 40B in, 60B out
        CPU: 121ms

May 31 01:49:24 <redacted> systemd[1]: Starting Atop advanced performance monitor...
May 31 01:49:24 <redacted> systemd[1]: Started Atop advanced performance monitor.
May 31 01:49:25 <redacted> sh[2269709]: existing file /var/log/atop/atop_20220531 has incompatible header
May 31 01:49:25 <redacted> sh[2269709]: (created by version 2.6 - current version 2.7)
May 31 01:49:25 <redacted> systemd[1]: atop.service: Main process exited, code=exited, status=7/NOTRUNNING
May 31 01:49:25 <redacted> systemd[1]: atop.service: Failed with result 'exit-code'.
May 31 01:49:25 <redacted> systemd[1]: atop.service: Consumed 121ms CPU time, received 40B IP traffic, sent 60B IP traffic.
warning: error(s) occurred while switching to the new configuration
```
A quick look shows no proper changelog and I haven't looked at all the commits in between 2.6.0 and 2.7.1 yet.

@fabaff Do you know more about this breaking change?
