From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper produces binaries for build instead of host
Date: Sat, 28 May 2022 10:16:16 +0000
Message-ID: <175045.c1140229061@nixpkgs.nixlore.dev>
In-Reply-To: <175045@nixpkgs.nixlore.dev>
References: <175045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175045#issuecomment-1140229061
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something that seems to fix the problem, weirdly, is to add `makeBinaryWrapper` to `buildInputs` instead of `nativeBuildInputs`, and use `${cc}/bin/${cc.targetPrefix}cc` in https://github.com/NixOS/nixpkgs/blob/dbd004ea9bee830402aa410c6b8a0a493efa454b/pkgs/build-support/setup-hooks/make-binary-wrapper/default.nix#L17

I have no idea what's going on, need a cross-compilation guru (@sternenseemann ?).
