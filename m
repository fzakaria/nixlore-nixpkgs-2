From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.acme.certs fails to renew certs if email has changed.
Date: Mon, 19 Sep 2022 00:18:39 +0000
Message-ID: <190493.c1250420536@nixpkgs.nixlore.dev>
In-Reply-To: <190493@nixpkgs.nixlore.dev>
References: <190493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190493#issuecomment-1250420536
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately my logs don't go back far enough. The earliest record I have of this occuring is:

```
2022/07/21 04:53:27.154 -0400	+ set -euo pipefail
2022/07/21 04:53:27.155 -0400	+ cmp -s domainhash.txt certificates/domainhash.txt
2022/07/21 04:53:27.155 -0400	+ echo c228c387b7245edf24fc
2022/07/21 04:53:27.268 -0400	++ ls -1 accounts
2022/07/21 04:53:27.271 -0400	+ '[' -e certificates/s1.kevincox.ca.key -a -e certificates/s1.kevincox.ca.crt -a -n acme-v02.api.letsencrypt.org ']'
2022/07/21 04:53:27.272 -0400	+ lego --accept-tos --path . -d s1.kevincox.ca --email kevin@example --key-type ec256 --dns cloudflare -d '*.s1.kevincox.ca' -d nc.kevincox.ca renew --days 30
2022/07/21 04:53:28.233 -0400	2022/07/21 08:53:28 Account kevin@example is not registered. Use 'run' to register a new account.
2022/07/21 04:53:28.236 -0400	+ pem=out/full.pem
2022/07/21 04:53:28.236 -0400	+ is_expiration_skippable out/full.pem
2022/07/21 04:53:28.237 -0400	+ [[ -e out/full.pem ]]
2022/07/21 04:53:28.238 -0400	++ openssl x509 -noout -enddate
2022/07/21 04:53:28.238 -0400	++ set -euxo pipefail
2022/07/21 04:53:28.239 -0400	++ sed -e 's/^notAfter=//'
2022/07/21 04:53:28.239 -0400	++ grep notAfter
2022/07/21 04:53:28.390 -0400	+ [[ -n Sep 26 15:35:51 2022 GMT ]]
2022/07/21 04:53:28.390 -0400	+ expiration_line='Sep 26 15:35:51 2022 GMT'
2022/07/21 04:53:28.391 -0400	++ date -d 'Sep 26 15:35:51 2022 GMT' +%s
2022/07/21 04:53:28.501 -0400	+ expiration_date=1664206551
2022/07/21 04:53:28.503 -0400	++ date +%s
2022/07/21 04:53:28.505 -0400	+ [[ 67 -gt 30 ]]
2022/07/21 04:53:28.505 -0400	+ expiration_days=67
2022/07/21 04:53:28.505 -0400	+ expiration_s=5812943
2022/07/21 04:53:28.505 -0400	+ now=1658393608
2022/07/21 04:53:28.506 -0400	+ mv domainhash.txt certificates/
2022/07/21 04:53:28.506 -0400	nixos-acme: Ignoring failed renewal because expiration isn't within the coming 30 days
2022/07/21 04:53:28.506 -0400	+ echo 'nixos-acme: Ignoring failed renewal because expiration isn'\''t within the coming 30 days'
2022/07/21 04:53:28.554 -0400	+ chown acme:ssl_s1_kevincox_ca certificates/domainhash.txt certificates/s1.kevincox.ca.crt certificates/s1.kevincox.ca.issuer.crt certificates/s1.kevincox.ca.json certificates/s1.kevincox.ca.key
2022/07/21 04:53:28.557 -0400	+ cmp -s certificates/s1.kevincox.ca.crt out/fullchain.pem
2022/07/21 04:53:28.597 -0400	+ chmod 640 out/cert.pem out/chain.pem out/fullchain.pem out/full.pem out/key.pem
```

Interestingly it didn't occur on another server with the same ACME config. I'm not sure if I somehow bypassed it by changing the cert list or something else. Maybe lego failed part-way through such that the simple subdirectory check isn't enough but my deeper check found a file that hadn't been written yet. IDK if there is a clean way to ask lego if it thinks that an account is registered which would make this more robust and less dependent on implementation details.
