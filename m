From: "jhvst" <jhvst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd: add package option
Date: Mon, 12 Dec 2022 20:46:30 +0000
Message-ID: <205827.c1347292557@nixpkgs.nixlore.dev>
In-Reply-To: <205827@nixpkgs.nixlore.dev>
References: <205827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205827#issuecomment-1347292557
X-GitHub-Login: jhvst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it may actually be confusing for users at it implies that other versions could be used.

On the flip side, what are these integrations (broadly speaking), and if those are known, could it be documented what packages have these implicit requirements and instead pin those?

As time passes, I would guess it to become more frequent that people spend time troubleshooting their configurations not because they haven't pinned their package version or decided to try their luck with a non-default option, but instead, because the default option is an old version.

> Why can't you override pkgs.etcd?

I can, but that begs the question why are the 3.4 and 3.5 then packaged separately, if not for configuration ergonomics.

Nevertheless, I can see the tantrum with etcd and it being almost a thing of the past, but personally I don't think it should stop us from at least giving ergonomic options to use the latest software. With all the tooling that NixOS has for software rollbacks, I don't quite see why to be so afraid of people breaking their configurations with an opt-in feature -- if someone is running Kubernetes with 2018 configurations, they probably know they aren't on the bleeding edge. It's more confusing for me with a kernel built yesterday to pull in a package from 2018, when more up to date versions for that package exist even in the binary cache.
