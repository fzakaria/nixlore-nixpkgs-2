From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pkgs: add consideration for new packages
Date: Wed, 23 Aug 2023 12:12:05 +0000
Message-ID: <250352.rc1302923012@nixpkgs.nixlore.dev>
In-Reply-To: <250352.patch.34a465b74255@nixpkgs.nixlore.dev>
References: <250352@nixpkgs.nixlore.dev> <250352.patch.34a465b74255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250352#discussion_r1302923012
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -23,7 +23,25 @@ See the [CONTRIBUTING.md](../CONTRIBUTING.md) document for more general informat
> [...]
> +Each new package has a cost for the maintainers, Continuous Integration, caching servers and users downloading Nixpkgs.
> +
> +Before adding a new package, please consider the following questions:
> +
> +* Is the package ready for general use? We don't want to include projects that are going to be abandoned immediately. In case of doubt, check with upstream.
> +* Does the project have a license?
> +* How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small.
> +* Are you going to maintain the package? You should care enough about the package to be willing to maintain it for at least one release life-cycle.

I would put this bullet first, to enforce a requirement on personal responsibility:


```suggestion
* Are you willing to maintain the package? You should care enough about the package to be willing to keep it up and running for at least one complete Nixpkgs' release life-cycle.
```

If I understood correctly, the release life-cycle runs 6 months. To avoid loopholes like "next releast cut will happen in 2 months", requiring a full cycle should be enough.
