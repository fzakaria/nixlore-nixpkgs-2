From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cryptpad: 3.20.1 -> 4.9.0
Date: Tue, 10 Aug 2021 15:15:37 +0000
Message-ID: <133202.c896116778@nixpkgs.nixlore.dev>
In-Reply-To: <133202@nixpkgs.nixlore.dev>
References: <133202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133202#issuecomment-896116778
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-formatted with nixpkgs-fmt.

About the EOL dependencies: I found out that the root of this issue is a conflict in dependency resolution. I tried using bower in a node12 docker image:
```
Please note that,
    bootstrap-tokenfield#0.12.1 depends on bootstrap#~3.1.1 which resolved to bootstrap#3.1.1
    cryptpad depends on bootstrap#^v4.0.0 which resolved to bootstrap#4.6.0
Resort to using bootstrap#^v4.0.0 which resolved to bootstrap#4.6.0
Code incompatibilities may occur.
```

One can see here that bower ignores the older version of bootstrap and instead installs the newer one, despite both versions are required.

I verified that also `bower install --offline` in `buildBowerComponents` installs the new version and does not install the outdated one.

The only reason why we need to also fetch the outdated bootstrap and jquery is that `bower install --offline` crashes otherwise. But it does not install them.

From my side everything is ready now.
