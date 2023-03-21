From: "IslandUsurper" <IslandUsurper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: cross compile support
Date: Tue, 21 Mar 2023 19:50:25 +0000
Message-ID: <222407.c1478492400@nixpkgs.nixlore.dev>
In-Reply-To: <222407@nixpkgs.nixlore.dev>
References: <222407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222407#issuecomment-1478492400
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a review comment about setting an assert so that `enableHipe` isn't set on cross-compiles. I think that'd be too disruptive because it would require everyone doing this to make an overlay or something to override the default value of `enableHipe` on every version of Erlang. The whole purpose of Hipe (as best I can tell) is to speed up compilation when you have are doing a native-arch compile, so it makes sense for it to be disabled automatically.
