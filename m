From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve: > curl: (3) URL rejected: Malformed input to a URL function
Date: Wed, 12 Jul 2023 23:41:28 +0000
Message-ID: <242091.c1633339047@nixpkgs.nixlore.dev>
In-Reply-To: <242091@nixpkgs.nixlore.dev>
References: <242091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242091#issuecomment-1633339047
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bew Honestly im not sure. Checking my `/nix/store` it looks like the source is about 3.0GiB

```bash
~ du -sh /nix/store/rfxva36fcys7lmmqlmdjh1m6006zmgzy-davinci-resolve-src.zip
3.0G    **/nix/store/rfxva36fcys7lmmqlmdjh1m6006zmgzy-davinci-resolve-src.zip
```
So it filling up your `tmpfs` at `3,8G` makes sense.. Reading up on some other issues I think this might be what you are looking for if you are on NixOS, just adjust the tmpfs size larger than the default 50%:

https://search.nixos.org/options?channel=23.05&show=boot.tmp.tmpfsSize&from=0&size=50&sort=relevance&type=packages&query=tmpfs

https://github.com/NixOS/nixpkgs/issues/54707
https://github.com/NixOS/nixpkgs/issues/23912
