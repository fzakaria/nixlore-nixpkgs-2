From: "wingdeans" <wingdeans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] web-ext: build with NODE_ENV=production
Date: Thu, 28 Sep 2023 18:51:34 +0000
Message-ID: <256175.c1739845109@nixpkgs.nixlore.dev>
In-Reply-To: <256175@nixpkgs.nixlore.dev>
References: <256175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256175#issuecomment-1739845109
X-GitHub-Login: wingdeans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Setting `NODE_ENV` as an attribute results in this error:
> 
> ```js
> Error [ERR_MODULE_NOT_FOUND]: Cannot find package 'shelljs' imported from /build/source/scripts/bu>
> ```
Apparently this was because `npm ci` doesn't install `devDependencies` when `NODE_ENV` is set to production.

Using `--include=dev` in conjunction with `NODE_ENV` works and seems cleaner:
```nix
NODE_ENV = "production";
npmInstallFlags = "--include=dev";
```

> @wingdeans Do you want to add yourself as maintainer?

No thanks
