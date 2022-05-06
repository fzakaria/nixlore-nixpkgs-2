From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Disable beam VM distributed features
Date: Fri, 06 May 2022 22:35:58 +0000
Message-ID: <171853.c1120057059@nixpkgs.nixlore.dev>
In-Reply-To: <171853@nixpkgs.nixlore.dev>
References: <171853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171853#issuecomment-1120057059
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel this should be partially merged with my proposal. There are cases when one might wish to use BEAM distribution features with NixOS services. It may be valuable to add a `cookieFilePath` flag to the services (null or string path) that is null by default but allows providing a path if distribution features are desired.

If I'm being honest, it may be more valuable to wait for my PR (with `RELEASE_DISTRIBUTION` setting added to it) and simply have this behavior depend on that that, rather than implementing this behavior into every BEAM service individually which is always prone to errors with new contributions, although it means that I may want to have the mixRelease builder generate two derivations (one which is simply a wrapper on top of the other) to avoid having to rebuild the entire app based on the flag.

I may simplify my proposal and just put the onus of setting `RELEASE_COOKIE` on the user at runtime (error and exit in the wrapper if it is not set) rather than having the path be hardcoded into the derivation if distribution is enabled. This would also avoid the possibility of leaving it enabled when users implement new BEAM services which I mentioned the methodology in this PR being prone to.
