From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: Refactor eclipse plugin support to leverage p2
Date: Wed, 05 Jan 2022 09:54:01 +0000
Message-ID: <148006.c1005536780@nixpkgs.nixlore.dev>
In-Reply-To: <148006@nixpkgs.nixlore.dev>
References: <148006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148006#issuecomment-1005536780
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So you do have to jump through some hoops to get MAT working with the chart feature. It's awkward that you manually have to wire up the dependency on Birt.

In normal use of Eclipse when you install a plugin they can resolve dependencies from any of the update sites configured on the eclipse instance. The release repo `https://download.eclipse.org/releases/2021-12/` would be configured by default, and so it'd be queried for the required BIRT plugins under the hood when you try to install MAT and everything would just work.

For now I think my way is fine, everything will work if you put a little extra energy in, you just have to be more explicit about dependencies. If you'll indulge me to speculate on some future work that could help here though...

We could achieve better ergonomics in this case if we could find a version of the release repo that had a fixed content hash and use that as a default dependency for plugins. I believe this would also have allowed you to install MAT directly on "eclipse-platform" and not just "eclipse-jee".

Now, the release repo is a composite repo, and I suspect the component repos, e.g. `https://download.eclipse.org/releases/2021-12/202112081000/` have fixed content, but I can't find any documentation which guarantees this. We could probably also find a snapshot archive of it somewhere.

An alternative would be to build the release repo from source, which would be pretty cool. In turn we could define the different eclipses, "eclipse-jee" etc, in a consistent way in terms of "epp" meta-packages which depend on the release repo.

One thing at a time though.
