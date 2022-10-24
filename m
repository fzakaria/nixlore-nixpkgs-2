From: "telent" <telent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bundlerEnv doesn't work with local "unbuilt" gems ("path" source)
Date: Mon, 24 Oct 2022 13:57:13 +0000
Message-ID: <197556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197556
X-GitHub-Login: telent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Running `nix-shell` on a derivation that references a gemset.nix created from a Gemfile with a ["path" gem](https://bundler.io/man/gemfile.5.html#PATH) fails with an error message 

```
/nix/store/npp6x63wjgnh2yarmva01i678x7l7nzz-bundler-2.3.9/lib/ruby/gems/3.0.0/gems/bundler-2.3.9/lib/bundler/source/path.rb:209:in `load_spec_files': The path `/nix/store/mn46x6k95dwib0w1nkvf4al1lkwr21qn-gemfile-and-lockfile/gems/foo` does not exist. (Bundler::PathError)
```


### Steps To Reproduce


Given a Gemfile containing the line

```
gem 'foo', path: 'gems/foo'
```

when I run `bundix` this generates something like the following stanza in the gemset.nix

```
  foo = {
    dependencies = [];
    groups = ["default"];
    platforms = [];
    source = {
      path = gems/foo;
      type = "path";
    };
  };
```

and when I run `nix-shell` on a derivation that references this gemset.nix:

1. it doesn't install this gem anywhere - which is fine, because it's right here in my working directory

2. but: all of the created "wrapped" commands in the gemset - "rake" or "rails" or "bundle" etc - fail with

```
/nix/store/npp6x63wjgnh2yarmva01i678x7l7nzz-bundler-2.3.9/lib/ruby/gems/3.0.0/gems/bundler-2.3.9/lib/bundler/source/path.rb:209:in `load_spec_files': The path `/nix/store/mn46x6k95dwib0w1nkvf4al1lkwr21qn-gemfile-and-lockfile/gems/foo` does not exist. (Bundler::PathError)
```

As far as I can tell, this is because the wrapping copied my Gemfile{.lock} to a location in the store and set `$BUNDLE_GEMFILE` to that location. Ruby then decides to resolve the pathname in the Gemfile  'gems/foo' relative to that store location instead of the current directory.

### Expected behavior

For interactive nix-shell use I think the behaviour I would like is to resolve the pathname relative to the working directory (or more precisely, to the directory that the Gemfile was copied from)

* if there were some way to generate wrappers that don't set `$BUNDLE_GEMFILE`, that would actually work fine for this use case.  I don't know what the purpose of copying `Gemfile*` to the store is, but I assume it's needed for actual packaging when running nix-build instead of nix-shell.

* alternatively maybe the copied Gemfile could be rewritten to do something like

```
gem 'foo', path: "#{ENV['PWD']}/gems/foo"
```

but TBH that seems like it would make things more brittle.

As a general observation, the Bundler docs say

> gemfile (BUNDLE_GEMFILE): The name of the file that bundler should use as the Gemfile. *This location of this file also sets the root of the project, which is used to resolve relative paths in the Gemfile, among other things*. By default, bundler will search up from the current working directory until it finds a Gemfile.

(emphasis mine) which makes me think that setting it to someplace else is probably going "against the grain" of how the bundler authors expect things to work. But :shrug: it's ruby



### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.60, NixOS, 22.05 (Quokka), 22.05.2590.9a91318fffe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(dan): `""`
 - channels(root): `"nixos-22.05, telent-nixos-config"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197556
