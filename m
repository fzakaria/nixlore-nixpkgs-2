From: "brotherdust" <brotherdust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix broken genJqSecretsReplacementSnippet for jq 1.7
Date: Tue, 03 Oct 2023 00:30:29 +0000
Message-ID: <257932.c1743972169@nixpkgs.nixlore.dev>
In-Reply-To: <257932@nixpkgs.nixlore.dev>
References: <257932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257932#issuecomment-1743972169
X-GitHub-Login: brotherdust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encountered a new error. It doesn't seem to be related to this PR, but it is relevant as the module probably need some updating...
```
Oct 02 18:25:18 nixos-45ec i2rmqxycb00ggx6bfkkjbvdzny9xb4qg-gitlab-db-config[70167]:   Please add a :ci section to your database, following these instructions:
Oct 02 18:25:18 nixos-45ec i2rmqxycb00ggx6bfkkjbvdzny9xb4qg-gitlab-db-config[70167]:   https://docs.gitlab.com/ee/install/installation.html#configure-gitlab-db-settings.
Oct 02 18:25:18 nixos-45ec i2rmqxycb00ggx6bfkkjbvdzny9xb4qg-gitlab-db-config[70167]: ******************************************************************************
Oct 02 18:25:19 nixos-45ec i2rmqxycb00ggx6bfkkjbvdzny9xb4qg-gitlab-db-config[70167]: rake aborted!
```

And some warnings:
```
Oct 02 18:31:15 nixos-45ec i2rmqxycb00ggx6bfkkjbvdzny9xb4qg-gitlab-db-config[71013]: WARNING: The Rust extension for prometheus-client-mmap is unavailable, falling back to the legacy C extension.
Oct 02 18:31:15 nixos-45ec i2rmqxycb00ggx6bfkkjbvdzny9xb4qg-gitlab-db-config[71013]:   The Rust extension will be required in the next version. If you are compiling this gem from source,
Oct 02 18:31:15 nixos-45ec i2rmqxycb00ggx6bfkkjbvdzny9xb4qg-gitlab-db-config[71013]:   ensure your build system has a Rust compiler and clang: https://gitlab.com/gitlab-org/ruby/gems/prometheus-client-mmap
Oct 02 18:31:16 nixos-45ec i2rmqxycb00ggx6bfkkjbvdzny9xb4qg-gitlab-db-config[71013]: /nix/store/qds2l8ikj6simj6qvmsxnyf7w7n5zmya-gitlab-env-16.4.1/lib/ruby/gems/3.0.0/gems/unleash-3.2.2/lib/unleash/strategy/util.rb:8: warning: already initialized constant Unleash::Strategy::Util::NORMALIZER
Oct 02 18:31:16 nixos-45ec i2rmqxycb00ggx6bfkkjbvdzny9xb4qg-gitlab-db-config[71013]: /nix/store/a8frgd28j1ss5idq96gbm8k4sf151a1g-ruby3.0.6-unleash-3.2.2/lib/ruby/gems/3.0.0/gems/unleash-3.2.2/lib/unleash/strategy/util.rb:8: warning: previous definition of NORMALIZER was here
Oct 02 18:31:19 nixos-45ec i2rmqxycb00ggx6bfkkjbvdzny9xb4qg-gitlab-db-config[71013]:           ██     ██  █████  ██████  ███    ██ ██ ███    ██  ██████ 
Oct 02 18:31:19 nixos-45ec i2rmqxycb00ggx6bfkkjbvdzny9xb4qg-gitlab-db-config[71013]:           ██     ██ ██   ██ ██   ██ ████   ██ ██ ████   ██ ██      
Oct 02 18:31:19 nixos-45ec i2rmqxycb00ggx6bfkkjbvdzny9xb4qg-gitlab-db-config[71013]:           ██  █  ██ ███████ ██████  ██ ██  ██ ██ ██ ██  ██ ██   ███ 
Oct 02 18:31:19 nixos-45ec i2rmqxycb00ggx6bfkkjbvdzny9xb4qg-gitlab-db-config[71013]:           ██ ███ ██ ██   ██ ██   ██ ██  ██ ██ ██ ██  ██ ██ ██    ██ 
Oct 02 18:31:19 nixos-45ec i2rmqxycb00ggx6bfkkjbvdzny9xb4qg-gitlab-db-config[71013]:            ███ ███  ██   ██ ██   ██ ██   ████ ██ ██   ████  ██████  
Oct 02 18:31:19 nixos-45ec i2rmqxycb00ggx6bfkkjbvdzny9xb4qg-gitlab-db-config[71013]: ******************************************************************************
Oct 02 18:31:19 nixos-45ec i2rmqxycb00ggx6bfkkjbvdzny9xb4qg-gitlab-db-config[71013]:   Your database has a single connection, and single connections were
Oct 02 18:31:19 nixos-45ec i2rmqxycb00ggx6bfkkjbvdzny9xb4qg-gitlab-db-config[71013]:   deprecated in GitLab 15.9 https://docs.gitlab.com/ee/update/deprecations.html#single-database-connection-is-deprecated.
Oct 02 18:31:19 nixos-45ec i2rmqxycb00ggx6bfkkjbvdzny9xb4qg-gitlab-db-config[71013]:   Please add a :ci section to your database, following these instructions:
Oct 02 18:31:19 nixos-45ec i2rmqxycb00ggx6bfkkjbvdzny9xb4qg-gitlab-db-config[71013]:   https://docs.gitlab.com/ee/install/installation.html#configure-gitlab-db-settings.
Oct 02 18:31:19 nixos-45ec i2rmqxycb00ggx6bfkkjbvdzny9xb4qg-gitlab-db-config[71013]: ******************************************************************************
Oct 02 18:31:21 nixos-45ec i2rmqxycb00ggx6bfkkjbvdzny9xb4qg-gitlab-db-config[71013]: I, [2023-10-02T18:31:21.391340 #71013]  INFO -- : Raven 3.1.2 configured not to capture errors: DSN not set
```
