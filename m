From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netlify-cli: use buildNpmPackage
Date: Wed, 16 Aug 2023 23:00:59 +0000
Message-ID: <243664.c1681374648@nixpkgs.nixlore.dev>
In-Reply-To: <243664@nixpkgs.nixlore.dev>
References: <243664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243664#issuecomment-1681374648
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can tell, the directory structure after all of the `npm install` commands is (not exactly, just giving the idea):
```
package.json
package-lock.json
node_modules
    chalk
    ...
site
    package.json
    package-lock.json
    node_modules
        ...
```
and a script called `build:docs` run inside the `site` directory expects to find `chalk` in the root directory's node_modules (which node will find recursively).
