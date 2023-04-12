From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-driver: init at 1.30.1
Date: Wed, 12 Apr 2023 20:38:01 +0000
Message-ID: <223382.rc1164629398@nixpkgs.nixlore.dev>
In-Reply-To: <223382.rc1162503470@nixpkgs.nixlore.dev>
References: <223382@nixpkgs.nixlore.dev> <223382.rc1162503470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223382#discussion_r1164629398
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/driver.nix b/pkgs/development/web/playwright/driver.nix
> @@ -0,0 +1,140 @@
> [...]
> +      outputHashMode = "recursive";
> +      outputHashAlgo = "sha256";
> +      outputHash = {
> +        x86_64-darwin = "0z2kww4iby1izkwn6z2ai94y87bkjvwak8awdmjm8sgg00pa9l1a";
> +      }.${system} or throwSystem;
> +    } ''
> +      export PLAYWRIGHT_BROWSERS_PATH=$out
> +      ${driver}/bin/playwright install

this is just code moving around, if someone wants to do cross compilation he can do it in a follow up PR
