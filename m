From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox wrapper: write extraPrefsFiles before extraPrefs
Date: Mon, 12 Sep 2022 07:16:52 +0000
Message-ID: <190135.r1103585046@nixpkgs.nixlore.dev>
In-Reply-To: <190135@nixpkgs.nixlore.dev>
References: <190135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190135#pullrequestreview-1103585046
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I have checked the diff and run the following command. It works fine.
```bash
nix-build -I nixpkgs=. -o firefox-bin -E "let pkgs = (import <nixpkgs> {}); in pkgs.firefox-bin.override { extraPrefs=\"// an extra pref\"; }"

cat firefox-bin/usr/lib/firefox-bin-*/mozilla.cfg
```

Reviewed-by: taku0 <taku0@users.noreply.github.com>
