From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: playwright test
Date: Fri, 14 Apr 2023 20:06:38 +0000
Message-ID: <217693.c1509177971@nixpkgs.nixlore.dev>
In-Reply-To: <217693@nixpkgs.nixlore.dev>
References: <217693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217693#issuecomment-1509177971
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 I call node2nix on the following node-packages.json
 ```
 [
  {"@playwright/test": "1.30.0"}
]
```
then in my flake I have
 ```
    playwright-test-raw = (pkgs.callPackage ./default.nix { })."@playwright/test-1.30.0";

    playwright-test = playwright-test-raw.overrideAttrs(oa: {
          nativeBuildInputs = oa.nativeBuildInputs or [] ++ [
            pkgs.makeWrapper
          ];

          postInstall = ''
            # you need to set both the path and version else playwright looks into the wrong one
            wrapProgram $out/bin/playwright \
                --set-default PLAYWRIGHT_BROWSERS_PATH "${playwrightBrowsers}" \
                --prefix NODE_PATH : ${placeholder "out"}/lib/node_modules
          '';
        });
```
playwright-browsers is a fork of https://github.com/NixOS/nixpkgs/pull/223382 with versions that match my version of the node module. Note that "playwright-browsers" doesn't expose the browsers expected by playwirght (ie.,with the playwright patches) but the nixpkgs browsers in a  custom folder that respects the folder hierarchy expected by playwright. From my experience and other nixpkgs issues: firefox is currently broken but chrome works for basic usage. I haven't had the chance yet to test the more exoctic scenarii. Took me a while to understand all this.

This looks like a popular tool so I expect it will keep improving if we can get a good enough base to start with.
