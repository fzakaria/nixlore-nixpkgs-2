From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: remove overuses of `with lib;`
Date: Mon, 16 Sep 2024 12:11:39 +0000
Message-ID: <208242.c2352742686@nixpkgs.nixlore.dev>
In-Reply-To: <208242@nixpkgs.nixlore.dev>
References: <208242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208242#issuecomment-2352742686
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any performance benefit from this?

Depends. Inheriting things from lib inside of lib yields small performance improvements which stacks up when a function is called 10 000 times.

> but this should be a maintainer's decision, rather than an enforcement?

If you are working in a shared repo where you often read other peoples code, we need enforcements to write similar quality code, otherwise every module would look different and it would be way harder to understand things.

> The only way this probably should be enforced if you had something like Go which "auto-imports" the module you use so it is transparent to the editor if there are no performance implications.

That is done by your editor or go mod tidy. When running go build it will complain about missing things.
Also it only does that when the module is already imported by go.mod and not ambiguous. 

> when initially writing the library it's just a pain in the ass without with lib; and becomes annoying rather quickly.

Prefixing library functions with lib. is not much more work and compared to ambiguities which nested with's can cause that is worth it.

Eg https://github.com/NixOS/nixpkgs/commit/3b73ab96a727dccf1a05bc9fd9a8e39f1311ad37#diff-03fbf9f534327a96ff2a6a1b6b3aa40a397d3dd9cac950f5af0ed500316b7512L191-L192

> the enforcement of lib.mdDoc broke all my local modules back when it was introduced and now it's going away which also decided to spam a bunch of warnings

We changed the format of the descriptions from docbook to markdown. Unless you write plain text, the formatting would be wrong. If you converted the format already, removing lib.mdDoc is just one sed call away ``sed -i -e 's/lib.mdDoc //g' -e 's/mdDoc //g'``.
