From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeBinaryWrapper: protect wildcards in flags
Date: Mon, 18 Sep 2023 06:22:14 +0000
Message-ID: <255208.rc1328284743@nixpkgs.nixlore.dev>
In-Reply-To: <255208.rc1328030747@nixpkgs.nixlore.dev>
References: <255208@nixpkgs.nixlore.dev> <255208.rc1328030747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255208#discussion_r1328284743
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh b/pkgs/build-support/setup-hooks/make-binary-wrapper/make-binary-wrapper.sh

I haven't done a meticulous review of that entire file for quote hygiene. `--add-flags` and `--append-flags` are the only makeWrapper flags documented to accept multiple arguments in one space-separated string, so I would expect the other handlers to quote their values and not need this.
