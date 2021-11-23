From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GraalVM native images unnecessarily reference the GraalVM store path
Date: Tue, 23 Nov 2021 13:29:46 +0000
Message-ID: <140544.c976535673@nixpkgs.nixlore.dev>
In-Reply-To: <140544@nixpkgs.nixlore.dev>
References: <140544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140544#issuecomment-976535673
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing that's suboptimal is that it needs manual intervention for downstream users to benefit from this. Can't we inject the library path option in a wrapper for `native-image` or something?

I think I have a better idea. We can have a `mkNativeImage` that can add this flag to the native-image derivations. This way nobody needs to fiddle with those command-line arguments.
