From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: playwright
Date: Fri, 10 Feb 2023 07:47:38 +0000
Message-ID: <215450.c1425337900@nixpkgs.nixlore.dev>
In-Reply-To: <215450@nixpkgs.nixlore.dev>
References: <215450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215450#issuecomment-1425337900
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, now I see what you're trying to do 😉 If you're only looking for the CLI, try something like this:

```nix
{
  users.users.myuser.packages = [
    (pkgs.runCommand "wrapped-playwright" {} ''
      mkdir -p "$out/bin"
      makeWrapper "${pkgs.playwright}/bin/playwright" "$out/bin/playwright" \
        --set PLAYWRIGHT_BROWSERS_PATH "${pkgs.playwright.browsers}
    }))
  ];
}
```

This will create a new package with a single binary `playwright`, which is a script that executes the Playwright CLI preconfigured with the environment variable.
