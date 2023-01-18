From: "andrewhamon" <andrewhamon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme.defaults.dnsProvider is not actually used as a default
Date: Wed, 18 Jan 2023 00:25:10 +0000
Message-ID: <210807.c1386279966@nixpkgs.nixlore.dev>
In-Reply-To: <210807@nixpkgs.nixlore.dev>
References: <210807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210807#issuecomment-1386279966
X-GitHub-Login: andrewhamon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe this issue hasn't popped up before because people usually either use HTTP-01 for single domains with the default acmeRoot or use DNS-01 wildcard certs which require setting useAcmeHost on the vhost anyway. Your use case appears DNS-01 but not with wildcard certificates.

In my case, DNS validation is preferred for some non-public hosts, and while using a wildcard would work, it would lead to a slightly more complex (and less portable) vhost config :)

> We can't change default behaviour, certainly we cannot remove the default value for acmeRoot, so the best bet here would be documenting this behaviour in the manual so that people understand why it happens without knowing the priority of default options and all the other complexity happening here.

Would logging a warning be appropriate as well?
