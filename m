From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] agdaPackages.standard-library: 1.4 -> 1.5
Date: Tue, 26 Jan 2021 12:05:31 +0000
Message-ID: <110830.c767499621@nixpkgs.nixlore.dev>
In-Reply-To: <110830@nixpkgs.nixlore.dev>
References: <110830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110830#issuecomment-767499621
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MatthewDaggitt It's great that you put effort into graceful deprecation. The real problem is that Agda has no clear concept of what a package consists of, so we just build everything in `Everything.agda`, and nothing else. If people would make a local copy of `agda-stdlib`, they could still use the deprecated module, it would then be built when it's used. But `nixpkgs` tries to be "cleaner" than that and fail if anyone uses a deprecated module.
