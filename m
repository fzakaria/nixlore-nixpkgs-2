From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-23.05] curl: apply patch for CVE-2023-38039
Date: Wed, 13 Sep 2023 23:30:24 +0000
Message-ID: <254962.c1718441038@nixpkgs.nixlore.dev>
In-Reply-To: <254962@nixpkgs.nixlore.dev>
References: <254962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254962#issuecomment-1718441038
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built `curl.tests` on aarch64-linux and x86_64-linux and up to `curl` on aarch64-darwin and x86_64-darwin.

Couldn't reach `curlFull` on darwin because `openldap` tests fail. Could be a problem with the builder I'm using, not sure.

```
>>>>> 00:00:03 Starting test000-rootdse for mdb...
running defines.sh
Starting slapd on TCP/IP port 9011...
Using ldapsearch to retrieve the root DSE...
Waiting 5 seconds for slapd to start...
Waiting 5 seconds for slapd to start...
Waiting 5 seconds for slapd to start...
Waiting 5 seconds for slapd to start...
Waiting 5 seconds for slapd to start...
Waiting 5 seconds for slapd to start...
./scripts/test000-rootdse: line 61: kill: (23329) - No such process
ldap_sasl_bind(SIMPLE): Can't contact LDAP server (-1)
>>>>> Test failed
>>>>> 00:00:39 Failed   test000-rootdse for mdb after 36 seconds
(exit 255)
make[2]: *** [Makefile:320: mdb-yes] Error 255
make[2]: Leaving directory '/private/tmp/nix-build-openldap-2.6.4.drv-0/openldap-2.6.4/tests'
make[1]: *** [Makefile:287: test] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-openldap-2.6.4.drv-0/openldap-2.6.4/tests'
make: *** [Makefile:298: test] Error 2
```

Can repro on release-23.05, but hydra apparently can build it.
