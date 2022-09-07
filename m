From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Wed, 07 Sep 2022 02:43:17 +0000
Message-ID: <189539.c1238844236@nixpkgs.nixlore.dev>
In-Reply-To: <189539@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#issuecomment-1238844236
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~(These changelogs are probably helpful to nobody but Ivar since she's been incrementally reviewing this, but I'll write them up anyways.)~~

## `fetchNpmDeps`
- Support for hosted Git dependencies were added
  - Note that only Git dependencies hosted on GitHub, GitLab, BitBucket, and sr.ht (the last of which I didn't add support for in this push) will be able to be used with this fetcher, due to a limitation in npm. I really don't think this is an issue we should be too concerned about at present, as 99.9% of dependencies come from either npm or repositories on these services
  - Additionally, Git dependencies will only work on npm versions that use pacote v10 or higher. This notably does not include the version of npm that Node 14 ships 😕
- The cache insertion was separated from the rest of the logic, making things a bit cleaner
- Support for using empty/no hash was added, which means you don't have to use `lib.fakeHash` when generating the hash
- Tests were added, to ensure no breakage occurs
- The source is now cleaned, and a gitignore file was added
- I've removed the feature to print the resulting output hash
  - I'll probably re-add it once I figure out how I want to handle argument parsing, since right now there's no documentation other than reading the source code

## `buildNpmPackage`
- The custom routine for running install scripts (which was incorrect and unfaithful to how npm acts anyways) has been replaced with... just running `npm rebuild`
  - npm's [(poor) documentation on the command](https://docs.npmjs.com/cli/v8/commands/npm-rebuild) made me think this wasn't going to be helpful, but turns out it does exactly what we need
- ShellCheck directives were added, to set the shell to Bash
  - I may add some ignores since it still fires some incorrect "variable not defined" warnings, but not sure
- Local variables whose values never change are now declared with `local -r` to enforce immutability
- The `name` from `package.json` is now once again used as the package name during install, as opposed to `$pname` before
  - This was lost in the transition from Python to Bash for... whatever reason, I guess I forgot
- The `npm pack` parser filter was made just a smidge cleaner (`.[0] | .files` -> `.[0].files`), h/t @IvarWithoutBones
