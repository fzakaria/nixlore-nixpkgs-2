From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update Discourse and Discourse plugins
Date: Wed, 20 Dec 2023 11:29:08 +0000
Message-ID: <257294.c1864315512@nixpkgs.nixlore.dev>
In-Reply-To: <257294@nixpkgs.nixlore.dev>
References: <257294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257294#issuecomment-1864315512
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

This morning I tried to upgrade my discourse instance on our NixOS server and it failed:
```
❯ deploy .#cryptpad-nix
🚀 ℹ [deploy] [INFO] Running checks for flake in .
trace: warning: 
      `services.postgresql.ensureUsers.*.ensurePermissions` is used in your expressions,
      this option is known to be broken with newer PostgreSQL versions,
      consider migrating to `services.postgresql.ensureUsers.*.ensureDBOwnership` or
      consult the release notes or manual for more migration guidelines.

      This option will be removed in NixOS 24.05 unless it sees significant
      maintenance improvements.
    
warning: unknown flake output 'deploy'
error: builder for '/nix/store/c3m2dl9pmx8qfmiglgj4cgzn1yvp44ma-discourse-assets-3.2.0.beta1.drv' failed with exit code 1;
       last 25 log lines:
       > <internal:/nix/store/4khh1qa69fcca0h3fyqqwak963capr4v-ruby-3.2.2/lib/ruby/3.2.0/rubygems/core_ext/kernel_require.rb>:38:in `require'
       > <internal:/nix/store/4khh1qa69fcca0h3fyqqwak963capr4v-ruby-3.2.2/lib/ruby/3.2.0/rubygems/core_ext/kernel_require.rb>:38:in `require'
       > /nix/store/64c4nzqfyv81h7dlm7wxcj98jxxkjfz4-ruby3.2.2-bootsnap-1.16.0/lib/ruby/gems/3.2.0/gems/bootsnap-1.16.0/lib/bootsnap/load_path_cache/core_ext/kernel_require.rb:32:in `require'
       > /nix/store/xbdfvgvcljyly5gq1qi83przdwv9r98d-ruby3.2.2-zeitwerk-2.6.11/lib/ruby/gems/3.2.0/gems/zeitwerk-2.6.11/lib/zeitwerk/kernel.rb:38:in `require'
       > /nix/store/dz1jrmh0bjzlppsj672dn7bdvipgnz0v-ruby3.2.2-railties-7.0.7/lib/ruby/gems/3.2.0/gems/railties-7.0.7/lib/rails/application.rb:348:in `require_environment!'
       > /nix/store/dz1jrmh0bjzlppsj672dn7bdvipgnz0v-ruby3.2.2-railties-7.0.7/lib/ruby/gems/3.2.0/gems/railties-7.0.7/lib/rails/application.rb:506:in `block in run_tasks_blocks'
       > /nix/store/q4r1gmp87dr4bz9w0n3fpndpk38p0qa6-ruby3.2.2-sprockets-rails-3.4.2/lib/ruby/gems/3.2.0/gems/sprockets-rails-3.4.2/lib/sprockets/rails/task.rb:61:in `block (2 levels) in define'
       > /nix/store/c8zwvx1i9m5a7q7w6qgmjc65mvmpmwc9-discourse-ruby-env-3.2.0.beta1/lib/ruby/gems/3.2.0/gems/rake-13.0.6/exe/rake:27:in `<top (required)>'
       > /nix/store/c5yn7x0ackjhb6ik7hwad100bhgwk4xk-bundler-2.4.22/lib/ruby/gems/3.2.0/gems/bundler-2.4.22/lib/bundler/cli/exec.rb:58:in `load'
       > /nix/store/c5yn7x0ackjhb6ik7hwad100bhgwk4xk-bundler-2.4.22/lib/ruby/gems/3.2.0/gems/bundler-2.4.22/lib/bundler/cli/exec.rb:58:in `kernel_load'
       > /nix/store/c5yn7x0ackjhb6ik7hwad100bhgwk4xk-bundler-2.4.22/lib/ruby/gems/3.2.0/gems/bundler-2.4.22/lib/bundler/cli/exec.rb:23:in `run'
       > /nix/store/c5yn7x0ackjhb6ik7hwad100bhgwk4xk-bundler-2.4.22/lib/ruby/gems/3.2.0/gems/bundler-2.4.22/lib/bundler/cli.rb:492:in `exec'
       > /nix/store/c5yn7x0ackjhb6ik7hwad100bhgwk4xk-bundler-2.4.22/lib/ruby/gems/3.2.0/gems/bundler-2.4.22/lib/bundler/vendor/thor/lib/thor/command.rb:28:in `run'
       > /nix/store/c5yn7x0ackjhb6ik7hwad100bhgwk4xk-bundler-2.4.22/lib/ruby/gems/3.2.0/gems/bundler-2.4.22/lib/bundler/vendor/thor/lib/thor/invocation.rb:127:in `invoke_command'
       > /nix/store/c5yn7x0ackjhb6ik7hwad100bhgwk4xk-bundler-2.4.22/lib/ruby/gems/3.2.0/gems/bundler-2.4.22/lib/bundler/vendor/thor/lib/thor.rb:527:in `dispatch'
       > /nix/store/c5yn7x0ackjhb6ik7hwad100bhgwk4xk-bundler-2.4.22/lib/ruby/gems/3.2.0/gems/bundler-2.4.22/lib/bundler/cli.rb:34:in `dispatch'
       > /nix/store/c5yn7x0ackjhb6ik7hwad100bhgwk4xk-bundler-2.4.22/lib/ruby/gems/3.2.0/gems/bundler-2.4.22/lib/bundler/vendor/thor/lib/thor/base.rb:584:in `start'
       > /nix/store/c5yn7x0ackjhb6ik7hwad100bhgwk4xk-bundler-2.4.22/lib/ruby/gems/3.2.0/gems/bundler-2.4.22/lib/bundler/cli.rb:28:in `start'
       > /nix/store/c8zwvx1i9m5a7q7w6qgmjc65mvmpmwc9-discourse-ruby-env-3.2.0.beta1/lib/ruby/gems/3.2.0/gems/bundler-2.4.22/exe/bundle:37:in `block in <top (required)>'
       > /nix/store/c5yn7x0ackjhb6ik7hwad100bhgwk4xk-bundler-2.4.22/lib/ruby/gems/3.2.0/gems/bundler-2.4.22/lib/bundler/friendly_errors.rb:117:in `with_friendly_errors'
       > /nix/store/c8zwvx1i9m5a7q7w6qgmjc65mvmpmwc9-discourse-ruby-env-3.2.0.beta1/lib/ruby/gems/3.2.0/gems/bundler-2.4.22/exe/bundle:29:in `<top (required)>'
       > /nix/store/4khh1qa69fcca0h3fyqqwak963capr4v-ruby-3.2.2/bin/bundle:25:in `load'
       > /nix/store/4khh1qa69fcca0h3fyqqwak963capr4v-ruby-3.2.2/bin/bundle:25:in `<main>'
       > Tasks: TOP => environment
       > (See full trace by running task with --trace)
       For full logs, run 'nix log /nix/store/c3m2dl9pmx8qfmiglgj4cgzn1yvp44ma-discourse-assets-3.2.0.beta1.drv'.
error: 1 dependencies of derivation '/nix/store/swn12p1jh56q6zs0kf9xag7mhgyrf6f7-discourse-3.2.0.beta1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0cv2b176k7bd138wnf0lk3x1d4kgpzm8-discourse-rake.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4jxriw8s4dic3gn5zf0l3chddaqamxyl-nginx.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v4rk32d49ixqw8qhlv1lsxvxdfd4r2hq-unit-discourse.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/67skks1g7ds2rqlhlcg3gr3qsbj5n18k-discourse-rake_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b9d0kh1niqs2myqaixkrh7ii8sr2sdi3-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jvcjnawggg56v22930gl3cih0wsnfs2c-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hi87masfq9n8a8wzhzvwf30y4490m5jg-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zlr9vin7lj4j10gzvbnirwnlj20am8s2-nixos-system-discourse-24.05.20231217.91a0070.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c0da26i176ynz823w6jqjvzcc2aq9sml-activatable-nixos-system-discourse-24.05.20231217.91a0070.drv' failed to build
error: 1 dependencies of derivation '/nix/store/611rjamvdkszlx2vmj3sm6dssapklfa8-deploy-rs-check-activate.drv' failed to build
error: build of '/nix/store/611rjamvdkszlx2vmj3sm6dssapklfa8-deploy-rs-check-activate.drv', '/nix/store/ki452wkvf5i0qrgpnj5n7wakg16g3n4v-jsonschema-deploy-system.drv' failed
🚀 ❌ [deploy] [ERROR] Failed to check deployment: Nix checking command resulted in a bad exit code: Some(1)
```
Then I checked the latest tag from `discourse/discourse`: https://github.com/discourse/discourse/tags and `3.2.0beta3` is the latest one.

Therefore, this commit message is a bit missleading since it is: [`discourse: 3.1.0.beta4 -> 3.2.0.beta4`](https://github.com/NixOS/nixpkgs/pull/257294/commits/beee2842bdc9281c94c95ea9c89f20b3da53ffd3)
This is not an upgrade to `3.2.0beta4` but to `3.2.0beta1`.

Also, do you think we could plan an upgrade of Discourse soon ?
