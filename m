From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chickenPackages_5: overhaul ecosystem
Date: Tue, 20 Dec 2022 20:26:18 +0000
Message-ID: <206949.c1360141935@nixpkgs.nixlore.dev>
In-Reply-To: <206949@nixpkgs.nixlore.dev>
References: <206949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206949#issuecomment-1360141935
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, thanks for working on this.  I haven't been using chicken much lately, so you're more than welcome to add yourself as a maintainer.  Also don't consider my feedback blocking if you feel strongly about any of it.

> No dependency on the external project eggs2nix anymore. The entire update script is contained in the 16 lines of update.sh.

My concern with this that the ocaml dependency seems rather heavy.  Is there a way to do the same thing with chicken itself (or some other lisp)?  For me `nix path-info -rSh $(nix-build -A ocaml-ng.ocamlPackages_latest.sexp)` shows a 1.5G closure.

> Would you agree to remove the chicken-4 ecosystem? The upstream project has not seen an update in almost 2 years. Is there any reason to use chicken-4 over chicken-5?

The fact that it had changes in 2021 makes me think there's a possibility that it's still being used, so I'd be hesitant to rip it out.  Also, due to the fact that there's no shared code, it doesn't add a maintenance burden to chicken-5.  However, if we know/suspect that it's unmaintained, I think it would be best to mark it broken with a comment, and consider removing it after a reasonable period.

> The chicken project maintains a repository of the latest source code of all chicken eggs, which is at https://code.call-cc.org/cgi-bin/gitweb.cgi?p=eggs-5-latest.git . The entire download size of this folder is 24MiB in size. We are using this as a unified source now since it seems reasonable as it is only needed during build time anyway.

I'm not so sure about this.  I don't like the idea of sidestepping `chicken-install -r`, and it seems like it would make it difficult for a project to pin an old version of an egg, or use an alternate repository.

To me, `egg2nix` was meant to work like `node2nix`.  My chicken project has a deps file with a list of eggs, and I use `egg2nix` to generate the dependencies.

I think it might be a good idea to follow the example set by javascript:

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#javascript-packages-inside-nixpkgs-javascript-packages-nixpkgs

> As a rule of thumb, the package set should only provide _end user_ software packages, such as command-line utilities. Libraries should only be added to the package set if there is a non-NPM package that requires it.

> When it is desired to use NPM libraries in a development project, use the `node2nix` generator directly on the `package.json` configuration file of the project.

However, perhaps there's a counter-example from another language...
