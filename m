From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-driver: init at 1.30.1
Date: Tue, 18 Apr 2023 08:43:14 +0000
Message-ID: <223382.rc1169702962@nixpkgs.nixlore.dev>
In-Reply-To: <223382.rc1169167655@nixpkgs.nixlore.dev>
References: <223382@nixpkgs.nixlore.dev> <223382.rc1169167655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223382#discussion_r1169702962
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

I saw it was removed on master, I hesitated to remove it because I preferred to have firefox even if faulty but I followed your advice. I've let some (useless) nix code like `withChromium` as it may be reused again once we fix+reintroduce firefox
