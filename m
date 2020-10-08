From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] openssh: 8.3p1 -> 8.4p1
Date: Thu, 08 Oct 2020 05:15:12 +0000
Message-ID: <99959.c705334409@nixpkgs.nixlore.dev>
In-Reply-To: <99959@nixpkgs.nixlore.dev>
References: <99959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99959#issuecomment-705334409
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems https://github.com/NixOS/nixpkgs/pull/90264 undid our ability to have different versions for openssh and openssh_hpn, can you bring that back logic back and leave openssh_hpn at the old version? THe hpn repo often takes a long time to get updates so I think it's nicer to decouple those versions so folks can make their own choices about perf vs security.

Looking at the CVEs,
- https://nvd.nist.gov/vuln/detail/CVE-2020-15778 is about `scp` which is the OpenSSH folks [have said is outdated, inflexible, and not readily fixed](https://www.openssh.com/txt/release-8.0); fundamentally folks will need to move away from scp towards newer protocols like rsync: https://github.com/cpandya2909/CVE-2020-15778/#openssh-reply
- https://nvd.nist.gov/vuln/detail/CVE-2020-14145 is a medium information leak

I don't think either of these warrants breaking GSSAPI as well; historically the patches have taken multiple months to appear but they've shown up much more quickly for recent releases. I'm happy to wait a few days to see if a GSSAPI patch becomes available and include it, or otherwise I think we can change openssh_gssapi to also use an older openssh version until a patch is available to unblock updating the main openssh derivation to 8.4p1.

Some data from the last ~year on lag time in GSSAPI patch update:
| version | upstream release date | GSSAPI patch availability | delta |
| ---------- | ------------------------------- | ----------------------------------- | --------|
| 8.3p1    | [2020-05-27](https://www.openssh.com/txt/release-8.3) | [2020-06-07](https://salsa.debian.org/ssh-team/openssh/-/commit/e429009cde648a41479cd1b60ce972760a2bdabc) | 11 days |
| 8.2p1    | [2020-02-14](https://www.openssh.com/txt/release-8.2) | [2020-02-21](https://salsa.debian.org/ssh-team/openssh/-/commit/0278d31aafdb3b96a5c4c3c8d521bda0507e4cac) | 7 days |
| 8.1p1    | [2019-10-09](https://www.openssh.com/txt/release-8.1) | [2020-10-10](https://salsa.debian.org/ssh-team/openssh/-/commit/d07bd4e51f43ae74b7a08294d68bcd104933403e) | 1 day |
| 8.0p1    | [2019-04-17](https://www.openssh.com/txt/release-8.0) | [2019-06-09](https://salsa.debian.org/ssh-team/openssh/-/commit/86395f5f3444767002802ce4b5c27dcbb5d32286) | 53 days |
