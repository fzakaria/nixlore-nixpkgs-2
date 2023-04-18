From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-driver: init at 1.30.1
Date: Tue, 18 Apr 2023 09:16:49 +0000
Message-ID: <223382.rc1169745727@nixpkgs.nixlore.dev>
In-Reply-To: <223382.rc1169167655@nixpkgs.nixlore.dev>
References: <223382@nixpkgs.nixlore.dev> <223382.rc1169167655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223382#discussion_r1169745727
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/driver.nix b/pkgs/development/web/playwright/driver.nix
> @@ -0,0 +1,139 @@
> [...]
> +
> +    # See here for the Chrome options:
> +    # https://github.com/NixOS/nixpkgs/issues/136207#issuecomment-908637738
> +    makeWrapper ${chromium}/bin/chromium $out/chromium-$CHROMIUM_REVISION/chrome-linux/chrome \
> +      --set SSL_CERT_FILE /etc/ssl/certs/ca-bundle.crt \
> +      --set FONTCONFIG_FILE ${fontconfig}
> +  '' + lib.optionalString withFirefox ''
> +    FIREFOX_REVISION=$(jq -r '.browsers[] | select(.name == "firefox").revision' $BROWSERS_JSON)

Let me know if you approve the PR in which case I'll merge and submit the node "playwright test" package.
