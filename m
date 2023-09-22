From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamdeck-ui: add wrapGAppsHook dependency
Date: Fri, 22 Sep 2023 20:05:29 +0000
Message-ID: <256741.r1640576044@nixpkgs.nixlore.dev>
In-Reply-To: <256741@nixpkgs.nixlore.dev>
References: <256741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256741#pullrequestreview-1640576044
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR!

This change causes the app to be double-wrapped:

```console
$ ls -la result/bin/
total 56
dr-xr-xr-x 2 root root     8 Dec 31  1969 .
dr-xr-xr-x 7 root root     7 Dec 31  1969 ..
-r-xr-xr-x 2 root root 15960 Dec 31  1969 streamdeck
-r-xr-xr-x 2 root root 15960 Dec 31  1969 streamdeckc
-r-xr-xr-x 2 root root 24312 Dec 31  1969 .streamdeckc-wrapped
-r-xr-xr-x 2 root root  3815 Dec 31  1969 ..streamdeckc-wrapped-wrapped
-r-xr-xr-x 2 root root 24312 Dec 31  1969 .streamdeck-wrapped
-r-xr-xr-x 2 root root  3803 Dec 31  1969 ..streamdeck-wrapped-wrapped
```

I don't know a lot about the wrappers, but I think I've seen double-wrapping solved with `makeWrapperArgs`.

We might also be able to get rid of the wrappers for `streamdeckc`.
