From: "aszenz" <aszenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-test: init at 1.31.1
Date: Fri, 28 Apr 2023 15:37:48 +0000
Message-ID: <227071.c1527746981@nixpkgs.nixlore.dev>
In-Reply-To: <227071@nixpkgs.nixlore.dev>
References: <227071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227071#issuecomment-1527746981
X-GitHub-Login: aszenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And is there a chance to make it work inside VS-Code with the Playwright extension (where you are supposed to do the actual development of the tests)?

Add this to your vscode settings

```json
"playwright.env": {
    "PLAYWRIGHT_BROWSERS_PATH": "/nix/store/mlyamflq8icq0lwfircr03aiba0dbzg3-chromium-playwright",
    "PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS": 1
  },
```
Unfortunately u have to hard code the nix store path, maybe there's a way to read it from env var in vscode
