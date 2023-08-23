From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wapiti: 3.1.7 -> 3.1.8
Date: Wed, 23 Aug 2023 06:51:41 +0000
Message-ID: <250814.c1689380664@nixpkgs.nixlore.dev>
In-Reply-To: <250814@nixpkgs.nixlore.dev>
References: <250814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250814#issuecomment-1689380664
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, thank you for checking. I think this slipped through because I was testing on aarch64-darwin, and when the hole is punched through the sandbox for localhost, it might also allow arbitrary DNS lookups?

Essentially, [this line](https://github.com/wapiti-scanner/wapiti/blob/e076399f887d340e55e17cb009b88f2401460989/wapitiCore/attack/mod_log4shell.py#L38) creates the `_dns_host` property:
```
try:
    self._dns_host = socket.gethostbyname(dns_endpoint)
except (OSError, TypeError):
    logging.error(f"Error: {dns_endpoint} is not a valid domain name")
    self.finished = True
```
and the new test `test_attack_unifi` is trying to resolve `http://perdu.com/`. I will disable the test.
