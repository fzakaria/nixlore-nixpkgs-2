From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] texlive: create scope
Date: Tue, 22 Aug 2023 09:44:47 +0000
Message-ID: <250416.c1687846207@nixpkgs.nixlore.dev>
In-Reply-To: <250416@nixpkgs.nixlore.dev>
References: <250416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250416#issuecomment-1687846207
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When accessing things via "fully qualified attr paths" such as `pkgsCross.aarch64-multiplatform.__splicedPackages.texlive.bin.core.__spliced`, everything should be spliced without any individual support by the specific derivations / scopes / whatever as it's handled from the top by `splice.nix`, which creates `__slpicedPackages` by recursing into all the attrs and adding the `__spliced` attributes to every derivation.

Adding custom splicing-magic is only neccessary when things in scope refer to each other "relatively" via the scope and not "fully qualified" via the top level. In this case, the splicing done in `__splicedPackages` is not applied yet, so the scope has to add the `__spliced` attributes for relative references itself.

But this means that there probably is no pretty way to debug whether the splicing is done correctly inside the scope, as we only have the "outside view" where `splice.nix` messes with the `__spliced` attributes (or does it? I don't fully understand all this splicing voodoo). So the only way to "correctly" debug the splicing in the scope is to check with which arguments the individual functions are actually called by inserting `builtins.trace` all over the place.
