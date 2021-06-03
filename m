From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeek: 4.0.1 -> 4.0.2
Date: Thu, 03 Jun 2021 07:15:25 +0000
Message-ID: <125443.r674949755@nixpkgs.nixlore.dev>
In-Reply-To: <125443@nixpkgs.nixlore.dev>
References: <125443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125443#pullrequestreview-674949755
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/125443#issuecomment-853629412)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-125443]$ ./results/zeek/bin/zeek -r /home/fab/nixpkgs/mini.pcapng 
1622704220.033659 warning in /nix/store/qm14qg127k2gkyfyxpawz4qbv45yvvvr-zeek-4.0.2/share/zeek/base/misc/find-checksum-offloading.zeek, line 54: Your trace file likely has invalid TCP and UDP checksums, ...
...ew/pr-125443]$ head dns.log 
#separator \x09
#set_separator  ,
#empty_field    (empty)
#unset_field    -
#path   dns
#open   2021-06-03-09-12-48
#fields ts      uid     id.orig_h       id.orig_p       id.resp_h       id.resp_p       proto   trans_id        rtt     query   qclass  qclass_name     qtype   qtype_name      rcode   rcode_name      AA      TC      RD      RA  Zanswers TTLs    rejected
#types  time    string  addr    port    addr    port    enum    count   interval        string  count   string  count   string  count   string  bool    bool    bool    bool    count   vector[string]  vector[interval]        bool
1622704212.857242       Ceufr916jqdbiQduKb      192.168.1.113   5353    224.0.0.251     5353    udp     0       -       _services._dns-sd._udp.local    -       -       -       -       0       NOERROR T       F       F       F   0_rtsp._tcp.local        4500.000000     F
1622704212.868260       CqYIK91OzZVd5J93i6      192.168.1.192   5353    224.0.0.251     5353    udp     0       -       _services._dns-sd._udp.local    -       -       -       -       0       NOERROR T       F       F       F   0_pmcd._tcp.local        4500.000000     F
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
