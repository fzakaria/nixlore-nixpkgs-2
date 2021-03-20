From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] doc: clarify dep spec into
Date: Sat, 20 Mar 2021 02:00:00 +0000
Message-ID: <117001.rc598046333@nixpkgs.nixlore.dev>
In-Reply-To: <117001.patch.39648017c269@nixpkgs.nixlore.dev>
References: <117001@nixpkgs.nixlore.dev> <117001.patch.39648017c269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117001#discussion_r598046333
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -116,18 +116,19 @@ On Linux, `stdenv` also includes the `patchelf` utility.
> [...]
> -The extension of `PATH` with dependencies, alluded to above, proceeds according to the relative platforms alone. The process is carried out only for dependencies whose host platform matches the new derivation’s build platform i.e. dependencies which run on the platform where the new derivation will be built. [^footnote-stdenv-native-dependencies-in-path] For each dependency \<dep\> of those dependencies, `dep/bin`, if present, is added to the `PATH` environment variable.
> +The extension of `PATH` is accomplished by simply adding `dep/bin`, if present. Understandibly, this is only done for dependencies who actually also run ("host") on the new derivation's build platform.
> 
> -The dependency is propagated when it forces some of its other-transitive (non-immediate) downstream dependencies to also take it on as an immediate dependency. Nix itself already takes a package’s transitive dependencies into account, but this propagation ensures nixpkgs-specific infrastructure like setup hooks (mentioned above) also are run as if the propagated dependency.
> +While Nix perfectly manages transitive dependencies, a _propagated_ depdency is one that (forward-)inserts itself into transitive downstream packages as _direct_ dependency. Therefore eventual downstream's setup-hooks and tooling also affect it. It is important to note, that propagated dependencies, since they are "fast-forwarded" to the downstream derviation, a _cross_ dependency might actually end up as a _native_ dependency.
> 
> -It is important to note that dependencies are not necessarily propagated as the same sort of dependency that they were before, but rather as the corresponding sort so that the platform rules still line up. The exact rules for dependency propagation can be given by assigning to each dependency two integers based one how its host and target platforms are offset from the depending derivation’s platforms. Those offsets are given below in the descriptions of each dependency list attribute. Algorithmically, we traverse propagated inputs, accumulating every propagated dependency’s propagated dependencies and adjusting them to account for the “shift in perspective” described by the current dependency’s platform offsets. This results in sort a transitive closure of the dependency relation, with the offsets being approximately summed when two dependency links are combined. We also prune transitive dependencies whose combined offsets go out-of-bounds, which can be viewed as a filter over that transitive closure removing dependencies that are blatantly absurd.
> +In order to propagate/flatten a dependency graph of _propagated_ dependencies, we describe the their platform-offset to their immediate depending propagated dependency by assigning two integers `h` (host-offset) & `t` (target-offset). We then traverse propagated inputs and fold their offsets as follows:

```suggestion
In order to propagate/flatten a dependency graph of _propagated_ dependencies, we describe their platform-offset to their immediate depending propagated dependency by assigning two integers `h` (host-offset) & `t` (target-offset). We then traverse propagated inputs and fold their offsets as follows:
```
