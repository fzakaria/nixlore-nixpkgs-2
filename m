From: "nifoc" <nifoc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ruby/nix-bundle-install: all packages with git sources are broken
Date: Mon, 23 Jan 2023 16:02:30 +0000
Message-ID: <212277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212277
X-GitHub-Login: nifoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:

1. build `anystyle-cli` from `nixpkgs-unstable` (because of `language_detector`)

This can be reproduced with any package that has a `git` source in its `gemset.nix`. So for example:

1. build `mastodon` from `nixpkgs-unstable` (because of `webpush`)
2. build `metasploit` from `nixpkgs-unstable`

Will fail in basically the same way.

### Build log
```
# anystyle-cli
$ nix log /nix/store/xjp41jpaai00sbqb66gynm792fn5acbh-ruby2.7.6-language_detector-0.1.2.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/zalsw51z2pgjappb479h2r3krsa0z18a-language_detector-8910279
source root is language_detector-8910279
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
@nix { "action": "setPhase", "phase": "installPhase" }
installing
buildFlags:
Traceback (most recent call last):
        10: from /nix/store/ra15vw7xx7vk2y6m5y1dzpr578bsrpdw-nix-bundle-install.rb:120:in `<main>'
         9: from /nix/store/d86l83x4xzj291pzicrja5r8d494wdsr-bundler-2.4.3/lib/ruby/gems/2.7.0/gems/bundler-2.4.3/lib/bundler/source/git.rb:166:in `specs'
         8: from /nix/store/d86l83x4xzj291pzicrja5r8d494wdsr-bundler-2.4.3/lib/ruby/gems/2.7.0/gems/bundler-2.4.3/lib/bundler/source/git.rb:324:in `fetch'
         7: from /nix/store/ra15vw7xx7vk2y6m5y1dzpr578bsrpdw-nix-bundle-install.rb:93:in `checkout'
         6: from /nix/store/2md8drwdkv4x7vgvmiwh7sb0zvgvd2vv-ruby-2.7.6/lib/ruby/2.7.0/fileutils.rb:467:in `cp_r'
         5: from /nix/store/2md8drwdkv4x7vgvmiwh7sb0zvgvd2vv-ruby-2.7.6/lib/ruby/2.7.0/fileutils.rb:1587:in `fu_each_src_dest'
         4: from /nix/store/2md8drwdkv4x7vgvmiwh7sb0zvgvd2vv-ruby-2.7.6/lib/ruby/2.7.0/fileutils.rb:1605:in `fu_each_src_dest0'
         3: from /nix/store/2md8drwdkv4x7vgvmiwh7sb0zvgvd2vv-ruby-2.7.6/lib/ruby/2.7.0/fileutils.rb:1589:in `block in fu_each_src_dest'
         2: from /nix/store/2md8drwdkv4x7vgvmiwh7sb0zvgvd2vv-ruby-2.7.6/lib/ruby/2.7.0/fileutils.rb:468:in `block in cp_r'
         1: from /nix/store/2md8drwdkv4x7vgvmiwh7sb0zvgvd2vv-ruby-2.7.6/lib/ruby/2.7.0/fileutils.rb:491:in `copy_entry'
/nix/store/2md8drwdkv4x7vgvmiwh7sb0zvgvd2vv-ruby-2.7.6/lib/ruby/2.7.0/fileutils.rb:491:in `realpath': No such file or directory @ rb_check_realpath_internal - ./.git (Errno::ENOENT)

# mastodon
$ nix log /nix/store/vfh7cbg4qlcmv8acg0a5m4m76ghz9afx-ruby3.0.4-webpush-0.3.8.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/64qhrmpp6chr645k8rjs7ramqx7800pj-webpush-f14a4d5
source root is webpush-f14a4d5
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
@nix { "action": "setPhase", "phase": "installPhase" }
installing
buildFlags:
/nix/store/wy09lv0h9m5187smfyq4yfmkiafhmzvc-ruby-3.0.4/lib/ruby/3.0.0/fileutils.rb:494:in `realpath': No such file or directory @ rb_check_realpath_internal - ./.git (Errno::ENOENT)
        from /nix/store/wy09lv0h9m5187smfyq4yfmkiafhmzvc-ruby-3.0.4/lib/ruby/3.0.0/fileutils.rb:494:in `copy_entry'
        from /nix/store/wy09lv0h9m5187smfyq4yfmkiafhmzvc-ruby-3.0.4/lib/ruby/3.0.0/fileutils.rb:471:in `block in cp_r'
        from /nix/store/wy09lv0h9m5187smfyq4yfmkiafhmzvc-ruby-3.0.4/lib/ruby/3.0.0/fileutils.rb:1597:in `block in fu_each_src_dest'
        from /nix/store/wy09lv0h9m5187smfyq4yfmkiafhmzvc-ruby-3.0.4/lib/ruby/3.0.0/fileutils.rb:1613:in `fu_each_src_dest0'
        from /nix/store/wy09lv0h9m5187smfyq4yfmkiafhmzvc-ruby-3.0.4/lib/ruby/3.0.0/fileutils.rb:1595:in `fu_each_src_dest'
        from /nix/store/wy09lv0h9m5187smfyq4yfmkiafhmzvc-ruby-3.0.4/lib/ruby/3.0.0/fileutils.rb:470:in `cp_r'
        from /nix/store/ra15vw7xx7vk2y6m5y1dzpr578bsrpdw-nix-bundle-install.rb:93:in `checkout'
        from /nix/store/87pvcgx32h611c341lzph1apdsk43fls-bundler-2.4.3/lib/ruby/gems/2.7.0/gems/bundler-2.4.3/lib/bundler/source/git.rb:324:in `fetch'
        from /nix/store/87pvcgx32h611c341lzph1apdsk43fls-bundler-2.4.3/lib/ruby/gems/2.7.0/gems/bundler-2.4.3/lib/bundler/source/git.rb:166:in `specs'
        from /nix/store/ra15vw7xx7vk2y6m5y1dzpr578bsrpdw-nix-bundle-install.rb:120:in `<main>'
```
### Additional context

I can reproduce this on `nixpkgs-unstable` on Linux and on macOS.

It looks like the `.git` folder used to be part of the "unpacked" gem before, but now it isn't anymore?

### Notify maintainers

@manveru @marsam @zimbatm

(Hopefully tagging the `bundix` maintainers is correct ...)

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.2.0, macOS 13.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.12.0`
 - channels(daniel): `"darwin"`
 - channels(root): `"nixpkgs-22.05pre340506.5c37ad87222"`
 - nixpkgs: `/nix/store/m6vc32j0zinnkd9n2wff8y4zc78f7yfy-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212277
