From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Thu, 06 Oct 2022 01:23:31 +0000
Message-ID: <189539.c1269183628@nixpkgs.nixlore.dev>
In-Reply-To: <189539@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#issuecomment-1269183628
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, all! A bit of a longer hiatus than planned, but I have some nice changes as always to go over. So, without further ado: the changes from the last push!

# `fetchNpmDeps`
- Support for printing the output hash was added, as well as a help message.
- Dependencies were bumped.
- Support for Git dependencies from `git.sr.ht` was added.
- More tests (one for every supported provider) for the hosted Git URL generation function were added.
- Cleaned up the function signature a bit.
- Added support for calling the function without passing an explicit `name`.
- `stdenvNoCC` is used over `stdenv`.
- Adjusted error to be inline with the diagnostic provided in `npmConfigHook`.

# `buildNpmPackage`
- **Documentation was added.**
  - Please, please, please give me feedback on these.
- **The hooks are now exposed** via `npmHooks` at top-level.
  - I think this approach is cleaner than `rustPlatform`, since we only need one package (Node). Of course, if you think otherwise, please let me know! Happy to discuss what the best option to do here is.
- The ability to pass flags to either specific npm commands, or all of them, has been added.
- Additional diagnostics have been added.
- Node version info was moved to being substituted (over environment variables used previously).
- `dontNpm*` was added to all phases, except `npmConfigHook`.
- `npmConfigHook` was moved to unconditionally adding itself to `postPatchHooks`.
  - This makes it possible to use other builders' `configurePhase`s (e.g. `buildGoModule`'s) while installing npm dependencies by simply declaring `npmDeps` and adding the hook to `nativeBuildInputs`.
- `node_modules` is copied (without development dependencies) to `$out` if the project didn't include this in their list of files to include.
  - Could have sworn I did this earlier, but guess not.
- `npm prune` is now ran after `npm pack`, and only if manually copying the `node_modules` directory on our own.
  - Some packages build in `prepack` or `prepare`, and this broke them.
  - `prepack` scripts should be able to be disabled with `npmPackFlagsArray = [ "--ignore-scripts" ]`, but currently this isn't obeyed by `npm pack`. (See https://github.com/npm/cli/pull/5651 for a patch that fixes this.)
  - Not sure if we want to prefer manually running the build script over letting the package do it in pack hooks.

With all these changes, I think it's time to undraft this PR. 🎉

Note that there is one outstanding issue I can remember, and that is https://github.com/NixOS/nixpkgs/pull/189539#discussion_r970001154. I still plan to implement this (won't be too hard), but I also want to get these changes out there ASAP.
