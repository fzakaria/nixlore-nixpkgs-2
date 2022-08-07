From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] arrow-cpp: 8.0.0 -> 9.0.0
Date: Sun, 07 Aug 2022 11:20:06 +0000
Message-ID: <185124.c1207385414@nixpkgs.nixlore.dev>
In-Reply-To: <185124@nixpkgs.nixlore.dev>
References: <185124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185124#issuecomment-1207385414
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to run `nixpkgs-review` due to the tensorflow and blis package builds causing an OOM even though I have 64G of RAM on the machine I'm using to test.

I tried running

```
nixpkgs-review rev HEAD --no-shell -P python38Packages.blis -P python38Packages.tensorflow -P python39Packages.blis -P python39Packages.tensorflow -P python3Packages.blis -P python3Packages.tensorflow
```

as well as

```
nixpkgs-review rev HEAD --no-shell --skip-package-regex 'blis|tensorflow'
```

but both times both blis and tensorflow are built.
