From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] googleearth-pro: Avoid dragging in stdenv
Date: Sun, 23 Apr 2023 21:13:53 +0000
Message-ID: <227793.c1519170000@nixpkgs.nixlore.dev>
In-Reply-To: <227793@nixpkgs.nixlore.dev>
References: <227793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227793#issuecomment-1519170000
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By only copying the directories from the upstream package, the number of paths
in the closure is reduced noticably (size not so much):

But if you look at the size of the whole closure, there _is_ a big size difference:

```
$ du -sch $(nix-store -qR result-before) | grep total
1.5G    total
$ du -sch $(nix-store -qR result) | grep total
894M    total
```
