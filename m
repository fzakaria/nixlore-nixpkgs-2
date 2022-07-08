From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: better error when trying to order submodules and optionTypes
Date: Fri, 08 Jul 2022 14:04:16 +0000
Message-ID: <180701.c1179027288@nixpkgs.nixlore.dev>
In-Reply-To: <180701@nixpkgs.nixlore.dev>
References: <180701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180701#issuecomment-1179027288
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not exactly silently ignored: you could still order the submodule definitions, but this order would only matter in *unspecified* ways (for example, if you ensure that one submodule definition A containing a list definition comes before another submodule definition B, then the lists will actually be merged in the reverse order `B ++ A`). So I probably agree that an error is good, although this could really use a better error message.

On the other hand, I now think we should *keep* the `priority` attribute in definitions, because I was able to use it in https://github.com/nix-community/home-manager/pull/2950#discussion_r916781041 to make DAG definitions like `dagEntry = mkBefore value;` work by pushing down the priority from the submodule definition to the `data` definition in the submodule. (I only did this when `value` is an actual `data` value rather than a submodule, so that we don't run into things like `dagEntry = mkAfter (dag.entryAnywhere (mkBefore value));` like you described. In this case the outer priority is ignored.)
