From: "chooh" <chooh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: binstubs die looking for `bundler/setup`
Date: Tue, 10 Nov 2020 12:17:48 +0000
Message-ID: <103299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103299
X-GitHub-Login: chooh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I am using nix and direnv to have a development environment for a rails application. My `shell.nix` looks like this:
```
with import <nixpkgs> {};

mkShell {
  name = "env";
  buildInputs = [
    ruby_2_5.devEnv
  ];
}
```
**To Reproduce**
Steps to reproduce the behavior:
1. cd tempdir
2. run shell `nix-shell -p ruby_2_5.devEnv`
3. execute:
```sh
GEM_HOME=$(pwd)
echo 'gem "rake"' > Gemfile
bundle install
bundle binstubs rake --path .
./rake -T
Traceback (most recent call last):
        2: from ./rake:27:in `<main>'
        1: from /nix/store/qfn1xq5ic1cwmd1iqnqxzl6ns3wk962p-ruby-2.5.8/lib/ruby/2.5.0/rubygems/core_ext/kernel_require.rb:92:in `require'
/nix/store/qfn1xq5ic1cwmd1iqnqxzl6ns3wk962p-ruby-2.5.8/lib/ruby/2.5.0/rubygems/core_ext/kernel_require.rb:92:in `require': cannot load such file -- bundler/setup (LoadError)
```
**Expected behavior**
I expect that I already have gem `bundler` and I don't have to install it again with `gem install bundler`.

**Notify maintainers**
@zimbatm

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(alex): `"nixpkgs-21.03pre251181.dd1b7e377f6"`
 - nixpkgs: `/Users/chooh/.nix-defexpr/channels/nixpkgs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103299
