From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: add alternative option to set credentials
Date: Fri, 21 Jul 2023 10:47:10 +0000
Message-ID: <244477.c1645385203@nixpkgs.nixlore.dev>
In-Reply-To: <244477@nixpkgs.nixlore.dev>
References: <244477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244477#issuecomment-1645385203
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I suppose everyone agrees this PR has value. Following your comments, I do not think `credentialFile` should be removed anymore.

I think the recommended way would be to use:
- `credentials` for all variables suffixed by `_FILE` (that should be all secrets)
- `credentialsFile` for variables not suffixed by `_FILE` that are private (but not secret) as defined in the [Credentials](https://go-acme.github.io/lego/dns/rfc2136/#credentials) sections of Lego documentation (e.g. [`RFC2136_NAMESERVER`](https://go-acme.github.io/lego/dns/rfc2136/), ...)
- `credentials` for variables not suffixed by `_FILE` that are not private as defined in the [Additional Configuration](https://go-acme.github.io/lego/dns/rfc2136/#additional-configuration) sections of Lego documentation (e.g. [`RFC2136_DNS_TIMEOUT`](https://go-acme.github.io/lego/dns/rfc2136/#additional-configuration), ...)

I have updated the PR with more explicit explanation for the new option.
