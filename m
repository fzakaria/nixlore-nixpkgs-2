From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.braintree: 4.6.0 -> 4.7.0
Date: Tue, 30 Mar 2021 11:46:01 +0000
Message-ID: <118011.r624157612@nixpkgs.nixlore.dev>
In-Reply-To: <118011@nixpkgs.nixlore.dev>
References: <118011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118011#pullrequestreview-624157612
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/118011#issuecomment-810152117)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-118011/results/python38Packages.braintree/lib/python3.8/site-packages]$ python
Python 3.8.8 (default, Feb 19 2021, 11:04:50) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import braintree
>>> gateway = braintree.BraintreeGateway(
...     braintree.Configuration(
...             environment=braintree.Environment.Sandbox,
...             merchant_id="your_merchant_id",
...             public_key="your_public_key",
...             private_key="your_private_key",
...     )
... )
>>> gateway.transaction.sale()
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
TypeError: sale() missing 1 required positional argument: 'params'
>>> gateway.transaction.sale({"amount": 100})
[...]
braintree.exceptions.authentication_error.AuthenticationError
```
Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
