From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Mon, 29 Mar 2021 02:53:09 +0000
Message-ID: <117881.c809029507@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-809029507
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun 28 Mar 2021, Michael Raskin wrote:
>
> > That is a very fair point and one I had not immediately considered, I guess it is all the more relevant on NixOS as we can not as easily just grab the binary release.
> 
> It might be not that bad with some amount of `patchelf`, but apparently the issues one would find have some similarities to the issues one needs to figure out to update a source build. Probably simpler/fewer, though.

Yes and no. While `patchelf` on the official binaries does work, you end up with some fairly nasty errors [1] when interacting with the package system for which the only solution really is that we have some moderately complex patch we apply to Julia at build time (off topic, but the reason why you see this PR is actually my desire to build that specific patch '^^).

[1]: https://builds.sr.ht/~ninjin/job/445206#task-test-314

> >Happy to rework this part as long as we can agree on some sort of policy going forward that I can document in the expressions. How about we continue using numbered releases (but do offer the aliases) and keep around releases not supported upstream for say six months? 
> 
> I am in favour of making -stable/-lts the default/recommended/documented/release-notes-mentioned way of doing things, pointing to the best approximation we have (I guess if latest is packaged in a half-broken way, this will continue pointing to the previous version). I, personally, is not even against immediate removal a short period after both conditions «upstream dropped support» and «things work as well as they worked for the previous release» hold. But preferably not before…
> 
> >Is there a good way to signal an upcoming deprecation to the Nixpkg end-user? I feel it is not really responsible on our side not to let them know that security patches etc. will not be coming their way.
> 
> Good question. I have a feeling that when the latest version is not packaged or not fully usable, the general policy would be against printing any warnings (both in terms of a top-level attribute not evaluating without warnings, which is a mandatory check for Nixpkgs, and in general terms of user having no way to get rid of the warning). We might even have a scheme where picking a numbered version requires going into something more complicated (possibly also not Hydra-built? not sure), so there partial support could even be a part of the attribute path; depends on what is the timeframe we are talking about,

Thank you, plenty of what you wrote there gave me further insight into how things are handled by the Nixpkgs community (I am still fairly new as a contributor even if I have used NixOS as a daily driver since 2018). I think it mostly boils down to: “Do not break userland”. This I can always get behind. ;) You have convinced me that we should keep the numbered versions around though, here is a proposal:

1. Each release branch gets its own expression as we already do: `x.y.nix` for `julia_xy`.
2. In our documentation we refer to `julia`, `julia-stable`, and `julia-lts` as the canonical names, but really they are aliases defined in `pkgs/top-level/aliases.nix` and we have a somewhat defined process as to when we point them to newer versions. This allows our users to “stay behind” by using the numbered versions if they so desire, even if we gradually retire them as the community “moves on”.
3. As soon as there is an RC, we create a new expression `x.y.nix` so that we can easily track the impact on the Julia/Nix ecosystem. If at the time of release of that stable branch things are looking fine, we change our aliases, if not, we hold off (I do note here that there is no RC process for the LTS, rather a stable becomes an LTS if it has been deemed stable by the Julia devs at the time it is superseded by another stable release. I believe we can trust them here as they have been very careful post-1.0 never to break an LTS by testing the whole package system for each backported patch).
4. I document this process in a `README.md` in `pkgs/development/compilers/julia` (along with links to relevant Julia documentation, etc.).

In regards to 3, the actual reason why I went down this rewrite rabbit hole was that I was working on building a CI system for monitoring the Julia package ecosystem on Nix to determine exactly what issues currently exist (PkgEvalNix [2]: It mostly a mock up, but you should get the general idea). Once finished, we could use it to track the impact throughout the RC process.

[2]: https://ninjin.srht.site/pkgevalnix

Thoughts?

Unrelated, I am fairly tired of rebuilding LLVM a gorillion times just by virtue of minute changes to the expression – it greatly slows down the process… Would it be frowned upon if I broke out an expression to build LLVM out of the main Julia expression using the same source? Defined in the same file as it will only ever be used by that specific Julia expression. I hear that Guix rips out the patches (I can not confirm as I stay clear from anything GPL) and patch their “vanilla” LLVM expression, but this is far too fragile for my taste as we have to keep the build process in sync with upstream Julia or risk potentially passing on truly nasty errors to our users (I mean, our expressions already deviated greatly from upstream Julia and we needed a rewrite). Is there precedence for this that I could look at or strong opinions against it?
