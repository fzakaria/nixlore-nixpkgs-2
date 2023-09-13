From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-rs: check that system libwebp was linked
Date: Wed, 13 Sep 2023 20:12:57 +0000
Message-ID: <254915.c1718255667@nixpkgs.nixlore.dev>
In-Reply-To: <254915@nixpkgs.nixlore.dev>
References: <254915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254915#issuecomment-1718255667
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: Wait wouldn't this fail for cross build/host pairs where [...]

Indeed it would, but intentionally because it would have the insecure libwebp version. currently there is no easy way to build a secure version on those systems.
One intermediate solution would be to add a `withSystemLibwebp` which is `!cross && !musl`, but then also set `knownVulnerabilities` if the the flag is false. So cross-compile would then be allowed, but only with `NIXPKGS_ALLOW_INSECURE=1`
