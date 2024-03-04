From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Mon, 04 Mar 2024 04:21:35 +0000
Message-ID: <190129.c1975672959@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1975672959
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood it seems to be related to the following:
> The 2xx+ bands would not include the runtime. So to build the 2xx band, you'd build 1xx, which would build the 1xx SDK and the shared runtime. Then those source-built outputs would be fed into the 2xx, 3xx, etc. SDK builds. Each branch would not be independently buildable such that each included the shared components. - https://github.com/dotnet/arcade/pull/13720#discussion_r1259944273

Maybe we might need to individually check out the SDK repo and then build that using the source-build SDK from 8.0.1xx?

In any case, I've left a comment (https://github.com/dotnet/source-build/discussions/4126#discussioncomment-8661927) in the source-build repo on the announcement of the 8.0.2 release asking about the 8.0.2xx branch.
