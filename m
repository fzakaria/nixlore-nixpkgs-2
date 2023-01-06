From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Fri, 06 Jan 2023 13:33:19 +0000
Message-ID: <201859.c1373630334@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1373630334
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, but there is a desire in Nixpkgs to minimize the bootstrapping seed, for exactly the same reason: security. And that is not only for the stdenv but really anywhere. The fact that we do this elsewhere does not make it less desirable.

I can understand the technical reasons, but do we have a better solution for now? It seems the major concern right now is that Python 2 is EOL and unsupported upstream (even if we have other upstreams supporting it, but this doesn't seem sufficient). Also, is there a movement already to reduce our bootstrapping seed or at least a RFC? Or is this just a desire of some folks in the community?

Remember that we have a bunch of conflicts of interests here in nixpkgs. While from a security standpoint reducing our dependency in binaries would be good, we also have this desire of having as much packages as possible (and I am not saying this is a good idea, it is just that it is something that the community seems to agree that is one of nixpkgs strong points).

The switch of pypy to use prebuilt binaries for bootstrapping is one of those things of compromise that is not worse than the current status quo, IMO.
