From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package/module request: tandoor recipes
Date: Mon, 29 Nov 2021 19:28:55 +0000
Message-ID: <145244.c981946878@nixpkgs.nixlore.dev>
In-Reply-To: <145244@nixpkgs.nixlore.dev>
References: <145244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145244#issuecomment-981946878
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, my in-progress packaging branch is here https://github.com/ambroisie/nixpkgs/tree/add-tandoor-recipes, where I am in the process of:

* making the project's (comprehensive) test-suite pass
		* about ~30 tests are not passing at the moment, mostly due to problems that look to be related to my second point
* compile the front-end
		* this is a Vue front-end, which does not have a `yarn.lock` in the repo (see https://github.com/TandoorRecipes/recipes/issues/1091 about that)
		* after generating a `yarn.lock` and adding it to nixpkgs, the following error appears when trying to use `mkYarnModule`:

If any passer-by has more experience with `yarn`, `vue`, and `django`, I'd be glad to hear your input.
```
warning Lockfile has incorrect entry for "workbox-webpack-plugin@^4.3.1". Ignoring it.
error Couldn't find any versions for "workbox-webpack-plugin" that matches "^4.3.1" in our cache (possible versions are ""). This is usually caused by a missing entry in the lockfile, running Yarn without the --offline flag may help fix this issue.
info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
```
