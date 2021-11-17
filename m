From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmp: use pname and version
Date: Wed, 17 Nov 2021 18:29:26 +0000
Message-ID: <146306.c971850867@nixpkgs.nixlore.dev>
In-Reply-To: <146306@nixpkgs.nixlore.dev>
References: <146306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146306#issuecomment-971850867
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On other such PRs name always got convert to ${pname}-${version} where pname is often converted to the actual string to make the code more readable. Please give me feedback how we want to handle this.

The reason I'm keeping the `name` variable here is that it's being used below in the derivation. Otherwise, I would indeed remove it as `${pname}-${version}` is the default. I guess another road would be to substitute the `${name}` uses below with `gmp-${version}`.
