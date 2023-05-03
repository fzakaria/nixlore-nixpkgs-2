From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antora: repackage using buildNpmPackage
Date: Wed, 03 May 2023 09:28:39 +0000
Message-ID: <229512.c1532713568@nixpkgs.nixlore.dev>
In-Reply-To: <229512@nixpkgs.nixlore.dev>
References: <229512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229512#issuecomment-1532713568
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That also makes me realise there's still `@antora/site-generator-default` in `node-packages.json`, but it gets built here. `@antora/site-generator-default` itself does not provide any binaries, so it might be worth deleting it from `node-packages.json` as well?
> 
> Good catch, does not sound useful to me.

I'm wondering what to do with `nodePackages.@antora/site-generator-default`. If we just remove it from the package set, it will get removed the next time `nodePackages` gets regenerated, and that theoretically could break some people's code if they were depending on it directly. Should we just alias it to `pkgs.antora` like `@antora/cli`?
