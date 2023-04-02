From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Beat singularity-tools up to shape
Date: Sun, 02 Apr 2023 11:09:27 +0000
Message-ID: <177908.c1493301351@nixpkgs.nixlore.dev>
In-Reply-To: <177908@nixpkgs.nixlore.dev>
References: <177908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177908#issuecomment-1493301351
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This now suggests another point, that we maybe want a `buildImage` that is extendable and overridable, including the possibility to override the default `contents`. One direction could be `makeOverride`, and I think there's a similar effort being undertaken for `dockerTools`:  https://github.com/NixOS/nixpkgs/pull/208944

Another possibility is the module system with support for `mkMerge`/`mkForce` etc, similar to NixOS. This could also be a viable approach to re-implement the upstream's "definition" files in pure Nix, so as to achieve a declarative interface to `buildImage`.

@ShamrockLee, `settings` approach sounds great, I think this should feel very native in Nixpkgs. Has your work gone into any PRs yet?
