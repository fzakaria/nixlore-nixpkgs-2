From: "rileyinman" <rileyinman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim's :ruby is nonfunctional
Date: Thu, 04 Feb 2021 00:43:27 +0000
Message-ID: <91760.c772937002@nixpkgs.nixlore.dev>
In-Reply-To: <91760@nixpkgs.nixlore.dev>
References: <91760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91760#issuecomment-772937002
X-GitHub-Login: rileyinman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having this issue on NixOS 20.09, or at least one that seems similar.

Detailed system info:
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.93, NixOS, 20.09.2787.6e7f25001fe (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.2787.6e7f25001fe"`
 - channels(riley): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Nvim `:checkhealth` error:
```
## Ruby provider (optional)
  - INFO: Ruby: ruby 2.6.6p146 (2020-03-31) [x86_64-linux]
  - INFO: Host: /nix/store/s0dd6za9xkflamjpxk4x8j6x6x6ys623-neovim-0.4.4/bin/nvim-ruby
  - ERROR: Command error (job=13, exit code 1): `/nix/store/s0dd6za9xkflamjpxk4x8j6x6x6ys623-neovim-0.4.4/bin/nvim-    ruby --version` (in '/home/riley')
    Output: /nix/store/xcq4x3rz12ip9ww0yc9dv4fln6fp0w63-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/        bundler/spec_set.rb:86:in `block in materialize': Could not find msgpack-1.2.6 in any of the sources (Bundler::      GemNotFound)  from /nix/store/xcq4x3rz12ip9ww0yc9dv4fln6fp0w63-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.     1.4/lib/bundler/spec_set.rb:80:in `map!' from /nix/store/xcq4x3rz12ip9ww0yc9dv4fln6fp0w63-bundler-2.1.4/lib/ruby/    gems/2.6.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:80:in `materialize' from /nix/store/                           xcq4x3rz12ip9ww0yc9dv4fln6fp0w63-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/definition.rb:     170:in `specs'  from /nix/store/xcq4x3rz12ip9ww0yc9dv4fln6fp0w63-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-     2.1.4/lib/bundler/definition.rb:237:in `specs_for' from /nix/store/xcq4x3rz12ip9ww0yc9dv4fln6fp0w63-bundler-2.1.     4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/definition.rb:226:in `requested_specs' from /nix/store/         xcq4x3rz12ip9ww0yc9dv4fln6fp0w63-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:101:    in `block in definition_method' from /nix/store/xcq4x3rz12ip9ww0yc9dv4fln6fp0w63-bundler-2.1.4/lib/ruby/gems/2.6.    0/gems/bundler-2.1.4/lib/bundler/runtime.rb:20:in `setup'  from /nix/store/xcq4x3rz12ip9ww0yc9dv4fln6fp0w63-         bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler.rb:149:in `setup'  from /nix/store/                 s0dd6za9xkflamjpxk4x8j6x6x6ys623-neovim-0.4.4/bin/nvim-ruby:18:in `<main>'
    Stderr: /nix/store/xcq4x3rz12ip9ww0yc9dv4fln6fp0w63-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/        bundler/spec_set.rb:86:in `block in materialize': Could not find msgpack-1.2.6 in any of the sources (Bundler::      GemNotFound)  from /nix/store/xcq4x3rz12ip9ww0yc9dv4fln6fp0w63-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.     1.4/lib/bundler/spec_set.rb:80:in `map!' from /nix/store/xcq4x3rz12ip9ww0yc9dv4fln6fp0w63-bundler-2.1.4/lib/ruby/    gems/2.6.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:80:in `materialize' from /nix/store/                           xcq4x3rz12ip9ww0yc9dv4fln6fp0w63-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/definition.rb:     170:in `specs'  from /nix/store/xcq4x3rz12ip9ww0yc9dv4fln6fp0w63-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-     2.1.4/lib/bundler/definition.rb:237:in `specs_for' from /nix/store/xcq4x3rz12ip9ww0yc9dv4fln6fp0w63-bundler-2.1.     4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/definition.rb:226:in `requested_specs' from /nix/store/         xcq4x3rz12ip9ww0yc9dv4fln6fp0w63-bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:101:    in `block in definition_method' from /nix/store/xcq4x3rz12ip9ww0yc9dv4fln6fp0w63-bundler-2.1.4/lib/ruby/gems/2.6.    0/gems/bundler-2.1.4/lib/bundler/runtime.rb:20:in `setup'  from /nix/store/xcq4x3rz12ip9ww0yc9dv4fln6fp0w63-         bundler-2.1.4/lib/ruby/gems/2.6.0/gems/bundler-2.1.4/lib/bundler.rb:149:in `setup'  from /nix/store/                 s0dd6za9xkflamjpxk4x8j6x6x6ys623-neovim-0.4.4/bin/nvim-ruby:18:in `<main>'
  - ERROR: Failed to run: /nix/store/s0dd6za9xkflamjpxk4x8j6x6x6ys623-neovim-0.4.4/bin/nvim-ruby --version
    - ADVICE:
      - Report this issue with the output of:
      - /nix/store/s0dd6za9xkflamjpxk4x8j6x6x6ys623-neovim-0.4.4/bin/nvim-ruby --version
```
