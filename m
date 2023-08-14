From: "whentze" <whentze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should `security.pki.caCertificateBlacklist` warn instead of error when encountering certificates not in the trust store?
Date: Mon, 14 Aug 2023 11:27:30 +0000
Message-ID: <249080.c1677147554@nixpkgs.nixlore.dev>
In-Reply-To: <249080@nixpkgs.nixlore.dev>
References: <249080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249080#issuecomment-1677147554
X-GitHub-Login: whentze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks so much for the quick respones :)

> If you're paranoid enough to want to distrust arbitrary CAs then you should already be keeping up to date with every cacerts bump anyway, because each new release might add a new CA that meets your criteria for being dropped. You can also parameterize your distrust list based on the cacerts version if you think you'll be moving backwards and forwards often.

That is a good point. In fact, I think a bunch of people would like an allowlist-type option instead.
You can of course remove the entire trust-store and provide your own PEMs, but that is quite a steep usability cliff.
Do you think an allowlist-by-name option that still takes the certificates thus named from the trust-store would be a good idea?

In that scenario, if you misspell a CA's name, it would still build, but then later fail "loudly" as you get cert validation errors. So it is fail-safe in that sense.
