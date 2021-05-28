From: "MarekPasnikowski" <MarekPasnikowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mastodon-init-db.service fails to execute
Date: Fri, 28 May 2021 19:12:19 +0000
Message-ID: <124541.c850618446@nixpkgs.nixlore.dev>
In-Reply-To: <124541@nixpkgs.nixlore.dev>
References: <124541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124541#issuecomment-850618446
X-GitHub-Login: MarekPasnikowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried disabling the automaticMigrations. The installation went through, but now I get the same error on runtime. Here is the situation  log when I refresh my Mastodon page:
```
maj 28 21:07:18 obikawa14 nginx[496000]: 2021/05/28 21:07:18 [crit] 496000#496000: *79 connect() to unix:/run/mastodon-web/web.socket failed (2: No such file or directory) while connecting to upstream, client: 89.228.60.53, server: mastodon.palin.pl, request: "GET / HTTP/2.0", upstream: "http://unix:/run/mastodon-web/web.socket:/", host: "mastodon.palin.pl"
maj 28 21:07:31 obikawa14 systemd[1]: mastodon-sidekiq.service: Scheduled restart job, restart counter is at 40.
maj 28 21:07:31 obikawa14 systemd[1]: Stopped Mastodon sidekiq.
maj 28 21:07:31 obikawa14 systemd[1]: mastodon-sidekiq.service: Consumed 4.255s CPU time, no IP traffic.
maj 28 21:07:31 obikawa14 systemd[1]: Started Mastodon sidekiq.
maj 28 21:07:31 obikawa14 sidekiq[498320]: `/nix/store/ar3xygprf0kk78xzpggh3fkcks15q97m-mastodon-3.4.0` is not writable.
maj 28 21:07:31 obikawa14 sidekiq[498320]: Bundler will use `/tmp/bundler20210528-498320-f8svqp498320' as your home directory temporarily.
maj 28 21:07:33 obikawa14 systemd[1]: mastodon-web.service: Scheduled restart job, restart counter is at 41.
maj 28 21:07:33 obikawa14 systemd[1]: Stopped Mastodon web.
maj 28 21:07:33 obikawa14 systemd[1]: mastodon-web.service: Consumed 3.725s CPU time, no IP traffic.
maj 28 21:07:33 obikawa14 systemd[1]: Started Mastodon web.
maj 28 21:07:33 obikawa14 puma[498329]: `/nix/store/ar3xygprf0kk78xzpggh3fkcks15q97m-mastodon-3.4.0` is not writable.
maj 28 21:07:33 obikawa14 puma[498329]: Bundler will use `/tmp/bundler20210528-498329-1249i6498329' as your home directory temporarily.
maj 28 21:07:34 obikawa14 puma[498329]: [498329] Puma starting in cluster mode...
maj 28 21:07:34 obikawa14 puma[498329]: [498329] * Puma version: 5.3.0 (ruby 3.0.1-p64) ("Sweetnighter")
maj 28 21:07:34 obikawa14 puma[498329]: [498329] *  Min threads: 5
maj 28 21:07:34 obikawa14 puma[498329]: [498329] *  Max threads: 5
maj 28 21:07:34 obikawa14 puma[498329]: [498329] *  Environment: production
maj 28 21:07:34 obikawa14 puma[498329]: [498329] *   Master PID: 498329
maj 28 21:07:34 obikawa14 puma[498329]: [498329] *      Workers: 2
maj 28 21:07:34 obikawa14 puma[498329]: [498329] *     Restarts: (✔) hot (✖) phased
maj 28 21:07:34 obikawa14 puma[498329]: [498329] * Preloading application
maj 28 21:07:35 obikawa14 sidekiq[498320]: 2021-05-28T19:07:35.691Z pid=498320 tid=arck INFO: Booting Sidekiq 6.2.1 with redis options {:driver=>:hiredis, :url=>"redis://127.0.0.1:6379/0", :namespace=>nil}
maj 28 21:07:35 obikawa14 sidekiq[498320]: 2021-05-28T19:07:35.753Z pid=498320 tid=arck WARN: Psych::SyntaxError: (<unknown>): did not find expected whitespace or line break while scanning a tag at line 22 column 20
maj 28 21:07:35 obikawa14 sidekiq[498320]: 2021-05-28T19:07:35.754Z pid=498320 tid=arck WARN: /nix/store/x56a57yznh736c6g52n8qizzakrzmp67-ruby-3.0.1/lib/ruby/3.0.0/psych.rb:456:in `parse'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/x56a57yznh736c6g52n8qizzakrzmp67-ruby-3.0.1/lib/ruby/3.0.0/psych.rb:456:in `parse_stream'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/x56a57yznh736c6g52n8qizzakrzmp67-ruby-3.0.1/lib/ruby/3.0.0/psych.rb:390:in `parse'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/x56a57yznh736c6g52n8qizzakrzmp67-ruby-3.0.1/lib/ruby/3.0.0/psych.rb:280:in `load'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/dyvjdfaf20ys0z05qmp239wyfx0pw4qp-mastodon-gems-3.4.0/lib/ruby/gems/3.0.0/gems/railties-6.1.3.2/lib/rails/secrets.rb:28:in `block in parse'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/dyvjdfaf20ys0z05qmp239wyfx0pw4qp-mastodon-gems-3.4.0/lib/ruby/gems/3.0.0/gems/railties-6.1.3.2/lib/rails/secrets.rb:25:in `each'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/dyvjdfaf20ys0z05qmp239wyfx0pw4qp-mastodon-gems-3.4.0/lib/ruby/gems/3.0.0/gems/railties-6.1.3.2/lib/rails/secrets.rb:25:in `each_with_object'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/dyvjdfaf20ys0z05qmp239wyfx0pw4qp-mastodon-gems-3.4.0/lib/ruby/gems/3.0.0/gems/railties-6.1.3.2/lib/rails/secrets.rb:25:in `parse'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/dyvjdfaf20ys0z05qmp239wyfx0pw4qp-mastodon-gems-3.4.0/lib/ruby/gems/3.0.0/gems/railties-6.1.3.2/lib/rails/application.rb:406:in `secrets'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/dyvjdfaf20ys0z05qmp239wyfx0pw4qp-mastodon-gems-3.4.0/lib/ruby/gems/3.0.0/gems/devise-4.8.0/lib/devise/secret_key_finder.rb:12:in `find'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/dyvjdfaf20ys0z05qmp239wyfx0pw4qp-mastodon-gems-3.4.0/lib/ruby/gems/3.0.0/gems/devise-4.8.0/lib/devise/rails.rb:37:in `block in <class:Engine>'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/dyvjdfaf20ys0z05qmp239wyfx0pw4qp-mastodon-gems-3.4.0/lib/ruby/gems/3.0.0/gems/railties-6.1.3.2/lib/rails/initializable.rb:32:in `instance_exec'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/dyvjdfaf20ys0z05qmp239wyfx0pw4qp-mastodon-gems-3.4.0/lib/ruby/gems/3.0.0/gems/railties-6.1.3.2/lib/rails/initializable.rb:32:in `run'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/dyvjdfaf20ys0z05qmp239wyfx0pw4qp-mastodon-gems-3.4.0/lib/ruby/gems/3.0.0/gems/railties-6.1.3.2/lib/rails/initializable.rb:61:in `block in run_initializers'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/x56a57yznh736c6g52n8qizzakrzmp67-ruby-3.0.1/lib/ruby/3.0.0/tsort.rb:228:in `block in tsort_each'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/x56a57yznh736c6g52n8qizzakrzmp67-ruby-3.0.1/lib/ruby/3.0.0/tsort.rb:350:in `block (2 levels) in each_strongly_connected_component'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/x56a57yznh736c6g52n8qizzakrzmp67-ruby-3.0.1/lib/ruby/3.0.0/tsort.rb:431:in `each_strongly_connected_component_from'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/x56a57yznh736c6g52n8qizzakrzmp67-ruby-3.0.1/lib/ruby/3.0.0/tsort.rb:349:in `block in each_strongly_connected_component'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/x56a57yznh736c6g52n8qizzakrzmp67-ruby-3.0.1/lib/ruby/3.0.0/tsort.rb:347:in `each'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/x56a57yznh736c6g52n8qizzakrzmp67-ruby-3.0.1/lib/ruby/3.0.0/tsort.rb:347:in `call'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/x56a57yznh736c6g52n8qizzakrzmp67-ruby-3.0.1/lib/ruby/3.0.0/tsort.rb:347:in `each_strongly_connected_component'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/x56a57yznh736c6g52n8qizzakrzmp67-ruby-3.0.1/lib/ruby/3.0.0/tsort.rb:226:in `tsort_each'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/x56a57yznh736c6g52n8qizzakrzmp67-ruby-3.0.1/lib/ruby/3.0.0/tsort.rb:205:in `tsort_each'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/dyvjdfaf20ys0z05qmp239wyfx0pw4qp-mastodon-gems-3.4.0/lib/ruby/gems/3.0.0/gems/railties-6.1.3.2/lib/rails/initializable.rb:60:in `run_initializers'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/dyvjdfaf20ys0z05qmp239wyfx0pw4qp-mastodon-gems-3.4.0/lib/ruby/gems/3.0.0/gems/railties-6.1.3.2/lib/rails/application.rb:384:in `initialize!'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/ar3xygprf0kk78xzpggh3fkcks15q97m-mastodon-3.4.0/config/environment.rb:5:in `<top (required)>'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/dyvjdfaf20ys0z05qmp239wyfx0pw4qp-mastodon-gems-3.4.0/lib/ruby/gems/3.0.0/gems/activesupport-6.1.3.2/lib/active_support/dependencies.rb:332:in `require'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/dyvjdfaf20ys0z05qmp239wyfx0pw4qp-mastodon-gems-3.4.0/lib/ruby/gems/3.0.0/gems/activesupport-6.1.3.2/lib/active_support/dependencies.rb:332:in `block in require'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/dyvjdfaf20ys0z05qmp239wyfx0pw4qp-mastodon-gems-3.4.0/lib/ruby/gems/3.0.0/gems/activesupport-6.1.3.2/lib/active_support/dependencies.rb:299:in `load_dependency'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/dyvjdfaf20ys0z05qmp239wyfx0pw4qp-mastodon-gems-3.4.0/lib/ruby/gems/3.0.0/gems/activesupport-6.1.3.2/lib/active_support/dependencies.rb:332:in `require'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/dyvjdfaf20ys0z05qmp239wyfx0pw4qp-mastodon-gems-3.4.0/lib/ruby/gems/3.0.0/gems/sidekiq-6.2.1/lib/sidekiq/cli.rb:265:in `boot_application'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/dyvjdfaf20ys0z05qmp239wyfx0pw4qp-mastodon-gems-3.4.0/lib/ruby/gems/3.0.0/gems/sidekiq-6.2.1/lib/sidekiq/cli.rb:37:in `run'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/dyvjdfaf20ys0z05qmp239wyfx0pw4qp-mastodon-gems-3.4.0/lib/ruby/gems/3.0.0/gems/sidekiq-6.2.1/bin/sidekiq:31:in `<top (required)>'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/ar3xygprf0kk78xzpggh3fkcks15q97m-mastodon-3.4.0/bin/sidekiq:20:in `load'
maj 28 21:07:35 obikawa14 sidekiq[498320]: /nix/store/ar3xygprf0kk78xzpggh3fkcks15q97m-mastodon-3.4.0/bin/sidekiq:20:in `<main>'
maj 28 21:07:35 obikawa14 systemd[1]: mastodon-sidekiq.service: Main process exited, code=exited, status=1/FAILURE
```
