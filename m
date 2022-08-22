From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocaml-vdom: init at 0.2
Date: Mon, 22 Aug 2022 10:02:16 +0000
Message-ID: <187622.c1222131213@nixpkgs.nixlore.dev>
In-Reply-To: <187622@nixpkgs.nixlore.dev>
References: <187622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187622#issuecomment-1222131213
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do I figure it out?

Build the package and explore what’s inside.

In `lib/ocaml/4.14.0/site-lib/ocaml-vdom/META` you can read:

> requires = "ojs"

In `lib/ocaml/4.14.0/site-lib/ocaml-vdom/dune-package` you’ll find:

>  (requires ojs)

Running `ocamlfind query -r ocaml-vdom` will list `ojs` (or fail with the message you’ve quoted earlier).

Here, I’d deduce that the `ojs` library is needed, but I don’t know about `js-of-ocaml-compiler`.
