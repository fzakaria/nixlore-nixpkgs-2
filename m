From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iosevka{,-bin}: 15.5.2 -> 15.6.3
Date: Sat, 13 Aug 2022 15:18:10 +0000
Message-ID: <185824.c1214175516@nixpkgs.nixlore.dev>
In-Reply-To: <185824@nixpkgs.nixlore.dev>
References: <185824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185824#issuecomment-1214175516
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wentasah It's hard to tell from this but could the `NODE_PATH` environment variable be off to explain why it can't find libraries... https://nodejs.org/api/modules.html#loading-from-the-global-folders. Does something like this magically help?

```nix
{
  buildPhase = ''
    export NODE_PATH="${pkgs.nodePackages.verda}/lib/node_modules:$NODE_PATH"
  '';
}
```

That said, `verda` should already be resolved given it's a dependency.
