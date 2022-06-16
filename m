From: "winny-" <winny-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nut: 2.7.4 -> 2.8.0 WIP
Date: Thu, 16 Jun 2022 15:52:16 +0000
Message-ID: <170930.c1157832963@nixpkgs.nixlore.dev>
In-Reply-To: <170930@nixpkgs.nixlore.dev>
References: <170930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170930#issuecomment-1157832963
X-GitHub-Login: winny-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like if one uses the following `wrapProgram` all busses are available for scan (with the above hackish patch):

```nix
  postInstall = ''
    wrapProgram $out/bin/nut-scanner --prefix LD_LIBRARY_PATH : \
      "$out/lib:${neon}/lib:${libusb-compat-0_1.out}/lib:${avahi}/lib:${freeipmi}/lib:${net-snmp.out.lib}/lib"
  '';
```

```
[root@stargate:~]# nut-scanner  -a
OLDNUT
USB
SNMP
XML
AVAHI
IPMI
EATON_SERIAL
```
