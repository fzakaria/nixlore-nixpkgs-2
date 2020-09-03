From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Thu, 03 Sep 2020 13:39:44 +0000
Message-ID: <91121.c686499063@nixpkgs.nixlore.dev>
In-Reply-To: <91121@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#issuecomment-686499063
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the journal-grepping approach is brittle here; I feel especially uncomfortable with the magic numbers in the `journalctl` commands. The nginx reload should also be irrelevant to the new certs being in place in the filesystem, right? This suggests to me that the finished target is reached erroneously.

Additionally, a suggestion to make the code and error message clearer: perform the string processing in python rather than building that big pipeline? something like (this code probably won't work OOtB!)

```python
print("Expected issuer: issuer")
actual_issuer = node.succeed(f"openssl x509 -noout -issuer -in /var/lib/acme/{cert_name}/{fname}").partition("=")[2]
print("Certificate issuer:", actual_issuer)
assert issuer == actual_issuer
ca_subject = node.succeed(f"openssl x509 -noout -subject -in /var/lib/acme/{cert_name}/chain.pem").partition("=")[2]
print("CA subject:", ca_subject)
assert issuer == ca_subject
```

(I love [python 3.6's formatted string literals](https://docs.python.org/3/reference/lexical_analysis.html#f-strings))
