From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sd_image size blown up
Date: Sat, 13 Jun 2020 22:22:00 +0000
Message-ID: <90230.c643685515@nixpkgs.nixlore.dev>
In-Reply-To: <90230@nixpkgs.nixlore.dev>
References: <90230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90230#issuecomment-643685515
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this is caused by my PR here: https://github.com/NixOS/nixpkgs/pull/85947

We switched `bzip2` to `zstd`, but `zstd` does not erase the original file, while `bzip2` does.

I created PR https://github.com/NixOS/nixpkgs/pull/90261 which hopefully fixes this by passing `--rm` to `zstd`.
