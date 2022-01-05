From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gcsfs.src: fix sha
Date: Wed, 05 Jan 2022 14:06:03 +0000
Message-ID: <153553.c1005713811@nixpkgs.nixlore.dev>
In-Reply-To: <153553@nixpkgs.nixlore.dev>
References: <153553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153553#issuecomment-1005713811
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change happens in `gcsfs/_version.py`:
```diff
25c25
<     git_refnames = " (HEAD -> main, tag: 2021.10.1)"
---
>     git_refnames = " (tag: 2021.10.1)"
```
https://github.com/fsspec/gcsfs/blob/7b5aee98724c7ca44a73524bf448089ac4b79b75/gcsfs/_version.py#L21-L27

This is still #84312 ... maybe we should ask upstream for help...

@ofborg build python38Packages.gcsfs python39Packages.gcsfs
