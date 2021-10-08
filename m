From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] prefetch-yarn-deps, fetchYarnDeps: init
Date: Fri, 08 Oct 2021 11:26:15 +0000
Message-ID: <140701.c938565108@nixpkgs.nixlore.dev>
In-Reply-To: <140701@nixpkgs.nixlore.dev>
References: <140701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140701#issuecomment-938565108
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with you on the fact that a pure nix-parser will be much use in nixpkgs. In order to not be IFD, the lock file would need to be commited, and that's not great. FOD sounds a much better solution (in my opinion too).

Another package suggestion I had if you are interested in testing more is https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/video/mirakurun/default.nix

In investigating yarn and the madness around it, we found a couple of places that are badly broken. For example in the 'react' lock https://github.com/facebook/react/blob/main/yarn.lock#L12604, a version of 'react-is' that fits the semver is not included. I'm not saying that the FOD should be mindful of these, but just saying that we might have problems with this approach on some packages. Personally I think as long as we can use this approach, we should still go for it.
