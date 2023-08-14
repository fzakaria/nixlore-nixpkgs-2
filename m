From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should `security.pki.caCertificateBlacklist` warn instead of error when encountering certificates not in the trust store?
Date: Mon, 14 Aug 2023 10:31:35 +0000
Message-ID: <249080.c1677077808@nixpkgs.nixlore.dev>
In-Reply-To: <249080@nixpkgs.nixlore.dev>
References: <249080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249080#issuecomment-1677077808
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure there's a great way of dealing with this.

This is deliberately a fatal error because, if it isn't, it's easy to end up not distrusting what you thought you were distrusting because the name doesn't match exactly.

If you're paranoid enough to want to distrust arbitrary CAs then you should already be keeping up to date with every cacerts bump anyway, because each new release might add a new CA that meets your criteria for being dropped. You can also parameterize your distrust list based on the cacerts version if you think you'll be moving backwards and forwards often.

In terms of finding a middle ground, though: I'd be supportive of adding an option to buildcatrust to downgrade the error to a warning and then expose that in the module as an option, though.
