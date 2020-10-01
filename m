From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Baloo on plasma5 indexes /nix and exclude list is not preserved
Date: Thu, 01 Oct 2020 11:04:11 +0000
Message-ID: <99120.c702059356@nixpkgs.nixlore.dev>
In-Reply-To: <99120@nixpkgs.nixlore.dev>
References: <99120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99120#issuecomment-702059356
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to this line, Baloo should only look for files in `$HOME/`:

```
folders[$e]=$HOME/
```

If I run `balooctl status` on files in the Nix store, it reports that indexing is disabled:

```
$ balooctl status $(readlink $(which balooctl))
File: /nix/store/kcr07bqv7sqm99p2nm9ldjl8s9m6k4kn-baloo-5.73.0-bin/bin/balooctl
Basic Indexing: Disabled
```

As far as I can tell, Baloo is not indexing the Nix store.
