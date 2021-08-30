From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skypeforlinux: 8.69.0.77 -> 8.75.0.140
Date: Mon, 30 Aug 2021 12:53:03 +0000
Message-ID: <135980.r741612626@nixpkgs.nixlore.dev>
In-Reply-To: <135980@nixpkgs.nixlore.dev>
References: <135980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135980#pullrequestreview-741612626
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The app no longer runs with this update:

```
./result/bin/skypeforlinux: error while loading shared libraries: libxshmfence.so.1: cannot open shared object file: No such file or directory
```

We should probably add `libxshmfence` to [**`rpath`**](https://github.com/NixOS/nixpkgs/blob/041c3c0c36df29dfc2e3df4a535e50ef08d72a06/pkgs/applications/networking/instant-messengers/skypeforlinux/default.nix#L12-L61) (seems that the app will then able to run).
