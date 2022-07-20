From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onlyoffice-documentserver: init at 7.1.1-23; nixos/onlyoffice: init
Date: Wed, 20 Jul 2022 14:18:44 +0000
Message-ID: <181258.c1190347170@nixpkgs.nixlore.dev>
In-Reply-To: <181258@nixpkgs.nixlore.dev>
References: <181258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181258#issuecomment-1190347170
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I drop this line
```
rewrite ^(\/web-apps\/apps\/(?!api\/).*)$ /${cfg.package.version}$1 redirect;
``` 

I get further, Onlyoffice starts loading but fails with an other error. The file `https://office.example.org/sdkjs/common/AllFonts.js` cannot be found.

The file seems to exist
```
ls -la /var/lib/onlyoffice/documentserver/sdkjs/common/AllFonts.js
-rw-r--r-- 1 onlyoffice onlyoffice 137983 Jul 20 14:15 /var/lib/onlyoffice/documentserver/sdkjs/common/AllFonts.js
```
