From: "Nebdir" <Nebdir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-nix failes to resolve packages properly
Date: Sun, 15 Oct 2023 16:55:29 +0000
Message-ID: <261049.c1763446701@nixpkgs.nixlore.dev>
In-Reply-To: <261049@nixpkgs.nixlore.dev>
References: <261049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261049#issuecomment-1763446701
X-GitHub-Login: Nebdir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shure, ill add this tomorrow. But maybe this helps already: the slash should be located between the baseurl and the package
 https://github.com/NixOS/nixpkgs/blob/9606c209b83b772aea897eeb1468aec9d21033c3/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh#L48

prefixing the package var. but this should be only there if the baseurl does not have already one at the end. 

my bash isnt good enaught to fix this, without breaking other edgecases. i thought about rebuilding the helper with rust, as i saw other issues about this script noticing that the amout of regex makes it more complicated to implement more fixes sooner. also a dedicated helper could solve other feature requests like the one about powershell api, authentication. could you add your opinion here if my thought makes sense? feels like a bit overengeneering the problem.
