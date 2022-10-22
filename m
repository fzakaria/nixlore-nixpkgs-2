From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playwright.browsers: fix build
Date: Sat, 22 Oct 2022 03:34:35 +0000
Message-ID: <197095.c1287600108@nixpkgs.nixlore.dev>
In-Reply-To: <197095@nixpkgs.nixlore.dev>
References: <197095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197095#issuecomment-1287600108
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
mkShell {
  buildInputs = [
    playwright
  ];

  PLAYWRIGHT_BROWSERS_PATH="${playwright.browsers}";
}
```
It works with chromium :tada: .

But with firefox I get:
```
❯ playwright open https://google.ca -b ff
[: Executable doesn't exist at /nix/store/rrpjbmgnklcfma57yv7iwjccrl4sxsgi-playwright-browsers/firefox-1357/firefox/firefox
╔═════════════════════════════════════════════════════════════════════════╗
║ Looks like Playwright Test or Playwright was just installed or updated. ║
║ Please run the following command to download new browsers:              ║
║                                                                         ║
║     npx playwright install                                              ║
║                                                                         ║
║ <3 Playwright Team                                                      ║
╚═════════════════════════════════════════════════════════════════════════╝
```
```
❯ exa -T /nix/store/rrpjbmgnklcfma57yv7iwjccrl4sxsgi-playwright-browsers/firefox-1357
/nix/store/rrpjbmgnklcfma57yv7iwjccrl4sxsgi-playwright-browsers/firefox-1357
└── firefox -> /nix/store/4m99m1z9zmw7l9cmh17i3b7vj0q3yxnp-firefox-106.0.1/bin/firefox
```
