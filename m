From: "remexre" <remexre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lispPackages: Just use CL_SOURCE_REGISTRY, not both CL_SOURCE_REGISTRY and asdf:initialize-source-registry
Date: Sun, 23 Jan 2022 18:31:48 +0000
Message-ID: <154939.c1019541428@nixpkgs.nixlore.dev>
In-Reply-To: <154939@nixpkgs.nixlore.dev>
References: <154939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154939#issuecomment-1019541428
X-GitHub-Login: remexre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, I think the other discussion #155851 includes succesfully building entire lispPackages.

Oh, excellent, I hadn't seen #155851; I wish there were a nice way to "watch on keywords" for new issues...

> `cl-async-base` unfortunately exists in `cl-async.asd`, so probably in your case ASDF tries to load `cl-async-base` without first loading `cl-async` in order to discover the definitions from `cl-async.asd` - something like that. There aren't many systems like that in QL (156 out of 4308, mostly `${foo}-test`), but ASDF permits it.

Ah, yep, I already have a few overrides for other systems mostly test systems that do that; with that, looks like I can build all the nixpkgs Quicklisp systems now.
