From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: fixup of 322d13e
Date: Tue, 28 Jul 2020 02:06:41 +0000
Message-ID: <94046.c664733035@nixpkgs.nixlore.dev>
In-Reply-To: <94046@nixpkgs.nixlore.dev>
References: <94046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94046#issuecomment-664733035
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After this change `qutebrowser` fails to load any website on my system, showing an error like:

```
Error while opening https://www.qutebrowser.org/ ERR_FAILED
```

And the debug logs show:

```
[12101:12121:0728/141326.375001:ERROR:nss_util.cc(748)] After loading Root Certs, loaded==false: NSS error code: -8018
[12101:12121:0728/141326.382404:ERROR:cert_verify_proc_nss.cc(977)] CERT_PKIXVerifyCert for start.duckduckgo.com failed err=-5992
```

`webkit` backend seems to work. And `webengine` backend used to work at least at `42cb16224f68b7d7640bb2e988480835ae8b5e8a`.

Googling this error vaguely points towards some library issues: https://lists.fedoraproject.org/archives/list/users@lists.fedoraproject.org/thread/VDOW2C6Q5XYW5SHWMQ5ILF2X5SVNWZQS/
