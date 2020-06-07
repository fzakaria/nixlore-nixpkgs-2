From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: postfix: refactored tls certificate configuration
Date: Sun, 07 Jun 2020 15:31:38 +0000
Message-ID: <89178.c640236248@nixpkgs.nixlore.dev>
In-Reply-To: <89178@nixpkgs.nixlore.dev>
References: <89178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89178#issuecomment-640236248
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Thanks for your answer! 
Even if I don't have a strong opinion on this issue, I was initially in favor of this PR because it follows the behavior recommended by the Postfix team (http://www.postfix.org/postconf.5.html#smtp_tls_cert_file):

> Do not configure client certificates unless you must present client TLS certificates to one or more servers. Client certificates are not usually needed, and can cause problems in configurations that work well without them. 

I however fully agree with:

> the notion that we could authenticate ourselves with strong cryptography but won't because some 0.001% of potential SMTP peers might not accept our incoming connection feels conceptually wrong. 

I'm really surprised with the Postfix team recommendation and I'm wondering if we are not missing something...

If the only motivation of removing the client TLS authentication is to support some SMTP servers that doesn't support this authentication, I agree with @peti that we should not make this behavior the default one.

Moreover, I'm running a Postfix NixOS server since more than 3 years and I never observed any issue related to this client TLS authentication configuration.

> Maybe another option would be to split up that PR into another PR which only change clientTlsCAFile and smtp{,d}_tls_security_level and wait for additional feedback on the question if we should configure client certificates by default.

@asbachb Yes! I think in this PR, we should switch to `smtp{,d}_tls_chain_files` and `smtp{,d}_tls_security_level` configuration variables by preserving the current behavior (ie. TLS client authentication is enabled by default). We could then discuss the TLS client authentication somewhere else (issue or PR).
