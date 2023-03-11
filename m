From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turbo: 1.7.0 -> 1.8.1
Date: Sat, 11 Mar 2023 10:17:30 +0000
Message-ID: <217476.c1464878718@nixpkgs.nixlore.dev>
In-Reply-To: <217476@nixpkgs.nixlore.dev>
References: <217476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217476#issuecomment-1464878718
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iivvaannxx yeah you're likely running `turbo` from node_modules instead of the one from nix.
Run `which turbo` to confirm.
Here's the shellHook I use:
```
        shellHook = ''
          npm i # for some reason yarn crashes without this (?)
          yarn
          rm -rf node_modules/.bin/turbo # use the one from nix
        '';
```
