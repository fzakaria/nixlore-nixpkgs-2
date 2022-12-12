From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Mon, 12 Dec 2022 22:00:29 +0000
Message-ID: <205190.r1214354770@nixpkgs.nixlore.dev>
In-Reply-To: <205190@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#pullrequestreview-1214354770
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> we don't even know if we need a relative normalisation yet. Personally I don't think we'll ever need it.

That's an argument *in favor* of not making that distinction in the name and go for `path.relative.normalise` as we originally intended. We can still say in `lib.path.append` that it takes a subpath as a second argument, as defined in the design document. If we should ever need it, relaxing relative paths and splitting out a subpath variant will not break existing code, and can be supported by warnings to consumers.

@roberth please review. Other than the last open naming question this look fine to merge to me.

Reviewed-by: fricklerhandwerk <fricklerhandwerk@users.noreply.github.com>
