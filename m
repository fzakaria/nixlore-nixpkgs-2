From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12, gcc13: always mangle __FILE__ into invalid store path
Date: Wed, 04 Oct 2023 20:30:31 +0000
Message-ID: <255192.c1747594704@nixpkgs.nixlore.dev>
In-Reply-To: <255192@nixpkgs.nixlore.dev>
References: <255192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255192#issuecomment-1747594704
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am recalling how I never got around to that with the Binutils patch, and then it became hard to maintain and that patch was puled out (by you no less :P).
> 
> I sorely miss that patch (now, because LLVM depends on libbfd for the LTO plugin, I always end up recompiling LLVM for new arches even though it is multitarget). I don't want you to lose this patch and miss it too. So I think the lesson is to submit upstream first.

binutils patch context: Heh, it's still there for outdated `2.38` if you want to have a look: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/misc/binutils/2.38/build-components-separately.patch . In case of this patch it's very invasive to the build system. `binutils` introduced extra internal libraries (and `nixpkgs` attributes) which does not make it easy to port and switch back/forth with the patch.

I agree downstream changes are a problem. I hoped `gcc` hack would be more self-contained: it's ok to drop the patch and get larger closures (no extra changes need to be proliferated to the rest of `nixpkgs`).

> To be clear I am definitely _not_ saying we should block doing this on them accepting the patch. Rather that there should at least be an email thread we can link in Nixpkgs, and have the upstreaming process be started. Perfectly fine if it a takes a while for it to resolve itself.

> @trofi Have you tried to submit this patch upstream?

This patch is a bit hacky as it hardcodes `NIX_STORE_DIR` variable and assumes rigid hash structure. More generic mangling mechanism might be more acceptable (some kind of template-based or regex-based mangling).

If you think it's fine as is I can propose to send it upstream as well. I can also do it optional upstream with a compile-time "on" flag.

Longer term I would prefer to be able to pass megabytes of options to `gcc` as is (and to `clang` as a byproduct):
- https://gcc.gnu.org/PR111527 
- https://lkml.org/lkml/2023/9/24/381
