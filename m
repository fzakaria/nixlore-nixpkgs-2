From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reveal-md: init at 5.2.0
Date: Wed, 10 Nov 2021 22:50:33 +0000
Message-ID: <144918.r803224049@nixpkgs.nixlore.dev>
In-Reply-To: <144918@nixpkgs.nixlore.dev>
References: <144918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144918#pullrequestreview-803224049
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Getting a build failure:
```
ERROR: Failed to download Chromium r674921! Set "PUPPETEER_SKIP_CHROMIUM_DOWNLOAD" env variable to skip download.
Error: getaddrinfo ENOTFOUND storage.googleapis.com
    at GetAddrInfoReqWrap.onlookup [as oncomplete] (dns.js:71:26)
  -- ASYNC --
    at BrowserFetcher.<anonymous> (/nix/store/dqxfrsbgq0v7wscry5s4pl1cd6wdbkx1-reveal-md-5.2.0/lib/node_modules/reveal-md/n>
    at Object.<anonymous> (/nix/store/dqxfrsbgq0v7wscry5s4pl1cd6wdbkx1-reveal-md-5.2.0/lib/node_modules/reveal-md/node_modu>
    at Module._compile (internal/modules/cjs/loader.js:1085:14)
    at Object.Module._extensions..js (internal/modules/cjs/loader.js:1114:10)
    at Module.load (internal/modules/cjs/loader.js:950:32)
    at Function.Module._load (internal/modules/cjs/loader.js:790:12)
    at Function.executeUserEntryPoint [as runMain] (internal/modules/run_main.js:76:12)
    at internal/main/run_main_module.js:17:47 {
  errno: -3008,
  code: 'ENOTFOUND',
  syscall: 'getaddrinfo',
  hostname: 'storage.googleapis.com'
}
npm ERR! code ELIFECYCLE
npm ERR! errno 1
npm ERR! puppeteer@1.19.0 install: `node install.js`
npm ERR! Exit status 1
npm ERR!
npm ERR! Failed at the puppeteer@1.19.0 install script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.
```
you will probably need to do something to:
```
  reveal-md = super.reveal-md.override({
    prePatch = ''
      export PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=1
    '';
  });
```
in `pkgs/development/node-packages/default.nix`
