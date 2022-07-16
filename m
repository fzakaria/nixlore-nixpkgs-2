From: "cumber" <cumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bundlerEnv fails if Gemfile uses File.read to read ruby version from .ruby-version
Date: Sat, 16 Jul 2022 05:33:49 +0000
Message-ID: <181693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181693
X-GitHub-Login: cumber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm setting up a nix-based development environment for an existing Ruby project. Using bundix and `bundlerEnv` seemed straightforward, but I hit this error when trying to `bundle exec` things:

    [!] There was an error parsing `Gemfile`: No such file or directory @ rb_sysopen - /nix/store/zkdzcalrwffd43csi9hg99rgh34643hl-gemfile-and-lockfile/.ruby-version. Bundler cannot continue.

This turned out to be because the `Gemfile` contained:

    ruby File.read(File.join(__dir__, '.ruby-version')).strip

But when using `bundlerEnv`, bundler is reading the `Gemfile` from that `gemfile-and-lockfile` derivation, not from my repository. That derivation seems to be produced here: https://github.com/NixOS/nixpkgs/blob/b6eeaa827589aa797154deef8dbb184a32314e94/pkgs/development/ruby-modules/bundled-common/default.nix#L81, and it only contains a copy of the `Gemfile` and `Gemfile.lock`, so `.ruby-version` isn't available where the `Gemfile` expects it to be.

I know we probably can't support every possible `Gemfile` if they can read from arbitrary files, but using `.ruby-version` as a single point of control for the desired Ruby version and reading it in the Gemfile like this seems to be a reasonably common idiom.

Do we think it's worth also including the `.ruby-version` file in that `confFiles` derivation, if it's present? Or perhaps instead adding an argument to `bundlerEnv` that would enable extra files to be included?

### Steps To Reproduce

I've created a minimal example repo here: https://github.com/cumber/gemfile-rubyversion-demo

1. Check out the above reposotiry
2. Enter a dev shell with `nix develop`
3. Run `bundle check`

### Expected behavior

It would be nice if the above just worked with no further configuration (would require the `.ruby-version` file to be copied alongside the `Gemfile`). But it would also be okay if I could supply additional configuration to `bundlerEnv` to make this work, even it doesn't work by default.

If just copying `.ruby-version` (if present) is an acceptable solution, I'd be happy to prepare a pull request. I'm just fairly new to the Ruby infrastructure in nixpkgs, and would rather someone who knows what they're doing tell me if that would be a bad idea (e..g would it cause problems by mass invalidating hashes, or something?).

### Notify maintainers

I am not sure who the maintainers would be. From the history, possibly @nyarly or @manveru ? Apologies for the spam if not.

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.49, NixOS, 22.11 (Raccoon), 22.11.20220626.f2537a5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos-21.03pre249162.1dc37370c48"`
 - nixpkgs: `/nix/store/1qz0d0cx49ic26jynvb6fqmzl138rj0s-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181693
