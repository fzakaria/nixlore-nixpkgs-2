From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: playwright test
Date: Mon, 27 Mar 2023 15:50:35 +0000
Message-ID: <217693.c1485384057@nixpkgs.nixlore.dev>
In-Reply-To: <217693@nixpkgs.nixlore.dev>
References: <217693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217693#issuecomment-1485384057
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am at this stage
```
playwright test  test/init/init.test.ts 

Running 0 tests using 0 workers

Error: test/init/init.test.ts:4:16: Playwright Test did not expect test() to be called here.
Most common reasons include:
- You are calling test() in a configuration file.
- You are calling test() in a file that is imported by the configuration file.
- You have two different versions of @playwright/test. This usually happens
  when one of the dependencies in your package.json depends on @playwright/test.

   at test/init/init.test.ts:4

  2 |
  3 | test('init', async ({ page }) => {
> 4 |   await page.goto('/')
    |                ^
  5 | })
  6 |

    at addFatalError (/nix/store/kxj6nk73l450g2xffsv44n37ma3rzsmn-node-dependencies-jinko-e2e-1.0.0/lib/node_modules/@playwright/test/lib/globals.js:51:17)
    at TestTypeImpl._currentSuite (/nix/store/kxj6nk73l450g2xffsv44n37ma3rzsmn-node-dependencies-jinko-e2e-1.0.0/lib/node_modules/@playwright/test/lib/testType.js:70:34)
    at TestTypeImpl._createTest (/nix/store/kxj6nk73l450g2xffsv44n37ma3rzsmn-node-dependencies-jinko-e2e-1.0.0/lib/node_modules/@playwright/test/lib/testType.js:77:24)
    at /nix/store/kxj6nk73l450g2xffsv44n37ma3rzsmn-node-dependencies-jinko-e2e-1.0.0/lib/node_modules/@playwright/test/lib/transform.js:240:12
    at Object.<anonymous> (/home/teto/nova/dango/e2e-candidate/test/init/init.test.ts:4:16)
=================
 no tests found.
=================
```
and not sure how to debug this. the playwright tracker is useless apart from https://github.com/microsoft/playwright/issues/13102 but not sure what to do.  playwright-test is at version 1.30.1
