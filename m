From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jax: 0.3.0 -> 0.3.1
Date: Sat, 19 Feb 2022 17:40:54 +0000
Message-ID: <160808.c1046069604@nixpkgs.nixlore.dev>
In-Reply-To: <160808@nixpkgs.nixlore.dev>
References: <160808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160808#issuecomment-1046069604
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change looks good to me.
```
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/alice/.cache/nixpkgs-review/pr-160808/build.nix
error: builder for '/nix/store/ykd2hzlfm52z39xfjls8yzgl32z311v9-python3.10-treeo-0.4.0.drv' failed with exit code 1;
       last 10 log lines:
       >   Stored in directory: /build/pip-ephem-wheel-cache-ik99h7bp/wheels/79/4b/9b/fc24941d75fdb959a71ee80195b2c89d6ae9389f9f0f80fb22
       > Successfully built treeo
       > Finished creating a wheel...
       > Finished executing pipBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./treeo-0.0.4-py3-none-any.whl
       > ERROR: Could not find a version that satisfies the requirement jax<0.3.0,>=0.2.18 (from treeo) (from versions: none)
       > ERROR: No matching distribution found for jax<0.3.0,>=0.2.18
       For full logs, run 'nix log /nix/store/ykd2hzlfm52z39xfjls8yzgl32z311v9-python3.10-treeo-0.4.0.drv'.
error: builder for '/nix/store/mamrlxvkjhls04cmyvk4rx4ciigana09-python3.9-treeo-0.4.0.drv' failed with exit code 1;
       last 10 log lines:
       > Successfully built treeo
       > Finished creating a wheel...
       > Finished executing pipBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./treeo-0.0.4-py3-none-any.whl
       > Requirement already satisfied: typing-extensions in /nix/store/5nfjpzqbp4ykc4mhp2lfdbvwkzjlw3k2-python3.9-typing-extensions-4.0.1/lib/python3.9/site-packages (from treeo==0.0.4) (4.0.1)
       > ERROR: Could not find a version that satisfies the requirement jax<0.3.0,>=0.2.18 (from treeo) (from versions: none)
       > ERROR: No matching distribution found for jax<0.3.0,>=0.2.18
       For full logs, run 'nix log /nix/store/mamrlxvkjhls04cmyvk4rx4ciigana09-python3.9-treeo-0.4.0.drv'.
error: 1 dependencies of derivation '/nix/store/3yvwymk6bvdmma04619d2vjm2hi34dki-python3.9-treex-0.6.9.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9nb4ppkck08h5am9lnc90j71vvcq6iad-python3.9-elegy-0.8.4.drv' failed to build
error: 4 dependencies of derivation '/nix/store/ynrd63bg6q50w8fi0hy75kf320hlqxgr-review-shell.drv' failed to build

```
From portion of output produced by `nixpkgs-review`, I can confirm breakage is not this PR.
