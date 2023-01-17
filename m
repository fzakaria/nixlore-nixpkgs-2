From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poetry: don't use poetry2nix
Date: Tue, 17 Jan 2023 12:23:32 +0000
Message-ID: <209534.c1385346555@nixpkgs.nixlore.dev>
In-Reply-To: <209534@nixpkgs.nixlore.dev>
References: <209534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209534#issuecomment-1385346555
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMHO this is the exact opposite direction to what nixpkgs should go towards as I see the current Python maintenance model in nixpkgs as unsustainable, and for the lack of a better word to express it, insane.

We cannot rely on upstreams lock files especially in the python world. The ``cryptography`` package is a perfect example why: Some upstreams pin it to before it was build with rust for various reasons but some of the more popular ones are that they either need to install rust, it takes to long to compile or because some cross platform issue. All those reasons do not apply to nixpkgs and are completely unacceptable to alone pin a 1.5 years old security relevant library for us.
``cryptography`` is a direct dependency of hundreds of packages and a indirect one of thousands. Patching hundreds of lock files is unsustainable work.



Fully relying on upsteams lock files create security and maintainer nightmares like https://github.com/NixOS/nixpkgs/issues/141368 

---

PS I also don't agree on the poetry2nix workflow, mainly that it is being vendored into nixpkgs. Most similar tools live fully outside nixpkgs and get patches applied in nixpkgs if necessary, hopefully only until the next update, or are fully inside the nixpkgs tree.
