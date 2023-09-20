From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Write meta attribute as JSON into the derivation
Date: Wed, 20 Sep 2023 15:12:28 +0000
Message-ID: <256296.c1727926935@nixpkgs.nixlore.dev>
In-Reply-To: <256296@nixpkgs.nixlore.dev>
References: <256296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256296#issuecomment-1727926935
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that this pulls in too much information into the build. While license is a part of sources, and license change wouldn't happen without needing a rebuild anyway, other pieces of information like current maintainer or level of brokenness on different platforms shouldn't affect the package.

Maybe we should tie license to the sources of the package and store that in derivations instead? Or maybe even keep it in "source" derivations and not in "package" derivations.

I'm not sure how this helps security vulnerability checks though. If we find a vulnerability in the package, we add it in meta and currently it doesn't trigger package rebuild, so you can compare store path and check if the package that you already have is now vulnerable. If you add this information into derivation, without CA you'll get a new output path and you won't be able to check it on already deployed systems.
