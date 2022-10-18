From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] changedetection-io: init at 0.39.20.4
Date: Tue, 18 Oct 2022 18:30:37 +0000
Message-ID: <196488.rc998580152@nixpkgs.nixlore.dev>
In-Reply-To: <196488.rc997742147@nixpkgs.nixlore.dev>
References: <196488@nixpkgs.nixlore.dev> <196488.rc997742147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196488#discussion_r998580152
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -0,0 +1,216 @@
> [...]
> +    makeWrapper ${chromium}/bin/chromium $out/chromium-$CHROMIUM_REVISION/chrome-linux/chrome \
> +      --set SSL_CERT_FILE /etc/ssl/certs/ca-bundle.crt \
> +      --set FONTCONFIG_FILE ${fontconfig}
> +  '' + lib.optionalString withFirefox ''
> +    FIREFOX_REVISION=$(jq -r '.browsers[] | select(.name == "firefox").revision' $BROWSERS_JSON)
> +    mkdir -p $out/firefox-$FIREFOX_REVISION
> +    ln -s ${firefox}/bin/firefox $out/firefox-$FIREFOX_REVISION/firefox
> +  '' + ''

No, I didn't but I assume we probably need one or two iterations to fully get this working.
