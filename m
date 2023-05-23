From: "leoluk" <leoluk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 13.2 fails to start
Date: Tue, 23 May 2023 00:18:26 +0000
Message-ID: <211117.c1558256320@nixpkgs.nixlore.dev>
In-Reply-To: <211117@nixpkgs.nixlore.dev>
References: <211117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211117#issuecomment-1558256320
X-GitHub-Login: leoluk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fundamental problem is that Nix store paths are hardcoded into Mathematica's config files at runtime, right? So it would seem that the FHS env is not a hack, but the right approach here to make this proprietary piece of software work. Can confirm the `--clean`/`--cleanStart` workaround works if you're not overly attached to your preferences.
