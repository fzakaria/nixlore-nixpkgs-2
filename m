From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: compass fails when executed
Date: Tue, 15 Nov 2022 13:56:21 +0000
Message-ID: <201322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201322
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After building `compass`, I tried to run it, but got an error (see Screenshots).

### Steps To Reproduce
Steps to reproduce the behavior:
1. On nixpkgs repository, run `nix-build -A compass`
2. Run `./result/bin/compass --help`

### Expected behavior
Successful execution of `compass`

### Screenshots
```
> ./result/bin/compass --help
[DEPRECATED] This Gemfile does not include an explicit global source. Not using an explicit global source may result in a different lockfile being generated depending on the gems you have installed locally before bundler is run. Instead, define a global source in your Gemfile like this: source "https://rubygems.org".
Traceback (most recent call last):
        3: from ./result/bin/compass:33:in `<main>'
        2: from /nix/store/dk3x8fzbgy10r6s346sfhq4vaazvxz1r-bundler-2.3.24/lib/ruby/gems/2.7.0/gems/bundler-2.3.24/lib/bundler.rb:161:in `setup'
        1: from /nix/store/dk3x8fzbgy10r6s346sfhq4vaazvxz1r-bundler-2.3.24/lib/ruby/gems/2.7.0/gems/bundler-2.3.24/lib/bundler/runtime.rb:13:in `setup'
/nix/store/dk3x8fzbgy10r6s346sfhq4vaazvxz1r-bundler-2.3.24/lib/ruby/gems/2.7.0/gems/bundler-2.3.24/lib/bundler/definition.rb:403:in `ensure_equivalent_gemfile_and_lockfile': You are trying to install in deployment mode after changing (Bundler::ProductionError)
your Gemfile. Run `bundle install` elsewhere and add the
updated ../../../../../nix/store/hg2pz2272byv73crcz42725s3zhb3125-gemfile-and-lockfile/Gemfile.lock to version control.

If this is a development machine, remove the /nix/store/hg2pz2272byv73crcz42725s3zhb3125-gemfile-and-lockfile/Gemfile freeze 
by running ``.

The list of sources changed
```
### Notify maintainers

@offlinehacker @nicknovitski @manveru

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
> nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/jkv35nzx1nh8g0d5p94k8i4zjg8j8i37-nix-info
copying path '/nix/store/jkv35nzx1nh8g0d5p94k8i4zjg8j8i37-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.77, NixOS, 22.11 (Raccoon), 22.11.20221109.872fcee`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201322
