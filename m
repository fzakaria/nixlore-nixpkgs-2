From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Mon, 03 Oct 2022 19:09:26 +0000
Message-ID: <190129.c1265905256@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1265905256
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IvarWithoutBones @GGG-KILLER I've updated this to just add the source-built sdk (and some small related changes).

I'd like your feedback on that, especially, common.nix, which was my effort to avoid duplication between the source and bin sdks.

One big thing I still need to deal with is the lack of a 'runtime' (and 'aspnetcore') package.  I should be able to extract these from the build output, but I'm wondering, would it make sense to have each sdk provide a runtime (e.g. `dotnetCorePackages.sdk_6_0.runtime`)?  Then we could just pass around the sdk to build things and use the corresponding runtime.  I know it's possible to combine SDKs, but that's not currently done in nixpkgs.
