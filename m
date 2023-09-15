From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitlab >=16.3.1 fails to start
Date: Fri, 15 Sep 2023 00:11:17 +0000
Message-ID: <255201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255201
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After https://github.com/NixOS/nixpkgs/pull/253404, it looks like `gitlab-db-config.service` is trying to create a log file in the nix store and write to it, which obviously fails.

 Click to view `journalctl -fu gitlab-db-config.service` at the time of death
```
Sep 14 16:46:03 blue systemd[1]: Starting gitlab-db-config.service...
Sep 14 16:46:10 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: WARNING: The Rust extension for prometheus-client-mmap is unavailable, falling back to the legacy C extension.
Sep 14 16:46:10 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]:   The Rust extension will be required in the next version. If you are compiling this gem from source,
Sep 14 16:46:10 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]:   ensure your build system has a Rust compiler and clang: https://gitlab.com/gitlab-org/ruby/gems/prometheus-client-mmap
Sep 14 16:46:11 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/g7g6xfiv7091zjawylfxkx57zns3x4rk-gitlab-env-16.3.1/lib/ruby/gems/3.0.0/gems/unleash-3.2.2/lib/unleash/strategy/util.rb:8: warning: already initialized constant Unleash::Strategy::Util::NORMALIZER
Sep 14 16:46:11 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/yg3cw3rvzg4r1v1q310ry9ni2n3cxmnh-ruby3.0.6-unleash-3.2.2/lib/ruby/gems/3.0.0/gems/unleash-3.2.2/lib/unleash/strategy/util.rb:8: warning: previous definition of NORMALIZER was here
Sep 14 16:46:13 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: I, [2023-09-14T16:46:13.902645 #46952]  INFO -- : Raven 3.1.2 configured not to capture errors: DSN not set
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: I, [2023-09-14T16:46:15.352654 #46952]  INFO -- : Migrating to RemoveForeignKeysFromU2fRegistrationsTable (20230314094213)
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: rake aborted!
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: StandardError: An error has occurred, all later migrations canceled:
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: Permission denied @ rb_sysopen - /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/log/migrations.log
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/spsrfd9zz9rj7bdld106830y64r8n3rc-ruby3.0.6-gitlab-labkit-0.34.0/lib/ruby/gems/3.0.0/gems/gitlab-labkit-0.34.0/lib/labkit/logging/json_logger.rb:36:in `initialize'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/json_logger.rb:33:in `new'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/json_logger.rb:33:in `build'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/json_logger.rb:28:in `info'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/database/with_lock_retries.rb:168:in `log'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/database/with_lock_retries.rb:132:in `block in run_block_with_lock_timeout'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/connection_adapters/abstract/transaction.rb:319:in `block in within_new_transaction'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/2xagni0h3yhrib16aricy379wkwkz1i3-ruby3.0.6-activesupport-7.0.6/lib/ruby/gems/3.0.0/gems/activesupport-7.0.6/lib/active_support/concurrency/load_interlock_aware_monitor.rb:25:in `handle_interrupt'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/2xagni0h3yhrib16aricy379wkwkz1i3-ruby3.0.6-activesupport-7.0.6/lib/ruby/gems/3.0.0/gems/activesupport-7.0.6/lib/active_support/concurrency/load_interlock_aware_monitor.rb:25:in `block in synchronize'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/2xagni0h3yhrib16aricy379wkwkz1i3-ruby3.0.6-activesupport-7.0.6/lib/ruby/gems/3.0.0/gems/activesupport-7.0.6/lib/active_support/concurrency/load_interlock_aware_monitor.rb:21:in `handle_interrupt'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/2xagni0h3yhrib16aricy379wkwkz1i3-ruby3.0.6-activesupport-7.0.6/lib/ruby/gems/3.0.0/gems/activesupport-7.0.6/lib/active_support/concurrency/load_interlock_aware_monitor.rb:21:in `synchronize'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/connection_adapters/abstract/transaction.rb:317:in `within_new_transaction'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/connection_adapters/abstract/database_statements.rb:316:in `transaction'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/database/with_lock_retries.rb:129:in `run_block_with_lock_timeout'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/database/with_lock_retries.rb:97:in `run'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/database/migrations/lock_retries_helpers.rb:52:in `with_lock_retries'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/database/migration_helpers/v2.rb:99:in `with_lock_retries'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/db/post_migrate/20230314094213_remove_foreign_keys_from_u2f_registrations_table.rb:7:in `up'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:873:in `public_send'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:873:in `exec_migration'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/database/migration_helpers/restrict_gitlab_schema.rb:33:in `block in exec_migration'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/database/query_analyzer.rb:37:in `within'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/database/migration_helpers/restrict_gitlab_schema.rb:30:in `exec_migration'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/database/migration_helpers/automatic_lock_writes_on_tables.rb:21:in `exec_migration'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:854:in `block (2 levels) in migrate'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/98k2l6b4ksqd1pr3rbza0n6ki7i2p513-ruby3.0.6-benchmark-0.2.0/lib/ruby/gems/3.0.0/gems/benchmark-0.2.0/lib/benchmark.rb:296:in `measure'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:853:in `block in migrate'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/connection_adapters/abstract/connection_pool.rb:215:in `with_connection'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:852:in `migrate'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:1046:in `migrate'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:1360:in `block in execute_migration_in_transaction'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:1413:in `ddl_transaction'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/database/migrations/lock_retry_mixin.rb:36:in `ddl_transaction'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:1359:in `execute_migration_in_transaction'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/database/migrations/runner_backoff/active_record_mixin.rb:21:in `execute_migration_in_transaction'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:1333:in `each'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:1333:in `migrate_without_lock'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:1282:in `block in migrate'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:1432:in `block in with_advisory_lock'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/database/migrations/pg_backend_pid.rb:15:in `block in with_advisory_lock_connection'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/connection_adapters/abstract/connection_pool.rb:215:in `with_connection'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:1447:in `with_advisory_lock_connection'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/database/migrations/pg_backend_pid.rb:12:in `with_advisory_lock_connection'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:1428:in `with_advisory_lock'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:1282:in `migrate'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:1117:in `up'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:1092:in `migrate'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/tasks/database_tasks.rb:262:in `migrate'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/railties/databases.rake:92:in `block (2 levels) in <top (required)>'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/yyayrz18bwj0ik1whazyivh40f4xm0m0-ruby3.0.6-sentry-ruby-5.8.0/lib/ruby/gems/3.0.0/gems/sentry-ruby-5.8.0/lib/sentry/rake.rb:26:in `execute'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/tasks/gitlab/db.rake:123:in `configure_database'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/tasks/gitlab/db.rake:101:in `block (3 levels) in <top (required)>'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/yyayrz18bwj0ik1whazyivh40f4xm0m0-ruby3.0.6-sentry-ruby-5.8.0/lib/ruby/gems/3.0.0/gems/sentry-ruby-5.8.0/lib/sentry/rake.rb:26:in `execute'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/g7g6xfiv7091zjawylfxkx57zns3x4rk-gitlab-env-16.3.1/lib/ruby/gems/3.0.0/gems/rake-13.0.6/exe/rake:27:in `<top (required)>'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: Caused by:
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: Errno::EACCES: Permission denied @ rb_sysopen - /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/log/migrations.log
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/spsrfd9zz9rj7bdld106830y64r8n3rc-ruby3.0.6-gitlab-labkit-0.34.0/lib/ruby/gems/3.0.0/gems/gitlab-labkit-0.34.0/lib/labkit/logging/json_logger.rb:36:in `initialize'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/json_logger.rb:33:in `new'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/json_logger.rb:33:in `build'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/json_logger.rb:28:in `info'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/database/with_lock_retries.rb:168:in `log'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/database/with_lock_retries.rb:132:in `block in run_block_with_lock_timeout'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/connection_adapters/abstract/transaction.rb:319:in `block in within_new_transaction'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/2xagni0h3yhrib16aricy379wkwkz1i3-ruby3.0.6-activesupport-7.0.6/lib/ruby/gems/3.0.0/gems/activesupport-7.0.6/lib/active_support/concurrency/load_interlock_aware_monitor.rb:25:in `handle_interrupt'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/2xagni0h3yhrib16aricy379wkwkz1i3-ruby3.0.6-activesupport-7.0.6/lib/ruby/gems/3.0.0/gems/activesupport-7.0.6/lib/active_support/concurrency/load_interlock_aware_monitor.rb:25:in `block in synchronize'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/2xagni0h3yhrib16aricy379wkwkz1i3-ruby3.0.6-activesupport-7.0.6/lib/ruby/gems/3.0.0/gems/activesupport-7.0.6/lib/active_support/concurrency/load_interlock_aware_monitor.rb:21:in `handle_interrupt'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/2xagni0h3yhrib16aricy379wkwkz1i3-ruby3.0.6-activesupport-7.0.6/lib/ruby/gems/3.0.0/gems/activesupport-7.0.6/lib/active_support/concurrency/load_interlock_aware_monitor.rb:21:in `synchronize'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/connection_adapters/abstract/transaction.rb:317:in `within_new_transaction'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/connection_adapters/abstract/database_statements.rb:316:in `transaction'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/database/with_lock_retries.rb:129:in `run_block_with_lock_timeout'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/database/with_lock_retries.rb:97:in `run'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/database/migrations/lock_retries_helpers.rb:52:in `with_lock_retries'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/database/migration_helpers/v2.rb:99:in `with_lock_retries'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/db/post_migrate/20230314094213_remove_foreign_keys_from_u2f_registrations_table.rb:7:in `up'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:873:in `public_send'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:873:in `exec_migration'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/database/migration_helpers/restrict_gitlab_schema.rb:33:in `block in exec_migration'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/database/query_analyzer.rb:37:in `within'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/database/migration_helpers/restrict_gitlab_schema.rb:30:in `exec_migration'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/database/migration_helpers/automatic_lock_writes_on_tables.rb:21:in `exec_migration'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:854:in `block (2 levels) in migrate'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/98k2l6b4ksqd1pr3rbza0n6ki7i2p513-ruby3.0.6-benchmark-0.2.0/lib/ruby/gems/3.0.0/gems/benchmark-0.2.0/lib/benchmark.rb:296:in `measure'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:853:in `block in migrate'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/connection_adapters/abstract/connection_pool.rb:215:in `with_connection'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:852:in `migrate'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:1046:in `migrate'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:1360:in `block in execute_migration_in_transaction'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:1413:in `ddl_transaction'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/database/migrations/lock_retry_mixin.rb:36:in `ddl_transaction'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:1359:in `execute_migration_in_transaction'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/database/migrations/runner_backoff/active_record_mixin.rb:21:in `execute_migration_in_transaction'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:1333:in `each'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:1333:in `migrate_without_lock'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:1282:in `block in migrate'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:1432:in `block in with_advisory_lock'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/database/migrations/pg_backend_pid.rb:15:in `block in with_advisory_lock_connection'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/connection_adapters/abstract/connection_pool.rb:215:in `with_connection'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:1447:in `with_advisory_lock_connection'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/gitlab/database/migrations/pg_backend_pid.rb:12:in `with_advisory_lock_connection'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:1428:in `with_advisory_lock'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:1282:in `migrate'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:1117:in `up'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/migration.rb:1092:in `migrate'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/tasks/database_tasks.rb:262:in `migrate'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/hp4wvqqlqi75713vz1rjnjmsbm79x7ml-ruby3.0.6-activerecord-7.0.6/lib/ruby/gems/3.0.0/gems/activerecord-7.0.6/lib/active_record/railties/databases.rake:92:in `block (2 levels) in <top (required)>'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/yyayrz18bwj0ik1whazyivh40f4xm0m0-ruby3.0.6-sentry-ruby-5.8.0/lib/ruby/gems/3.0.0/gems/sentry-ruby-5.8.0/lib/sentry/rake.rb:26:in `execute'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/tasks/gitlab/db.rake:123:in `configure_database'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/vga0jbcrl3s9pihdwabjzq1zpjrpdf3i-gitlab-16.3.1/share/gitlab/lib/tasks/gitlab/db.rake:101:in `block (3 levels) in <top (required)>'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/yyayrz18bwj0ik1whazyivh40f4xm0m0-ruby3.0.6-sentry-ruby-5.8.0/lib/ruby/gems/3.0.0/gems/sentry-ruby-5.8.0/lib/sentry/rake.rb:26:in `execute'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: /nix/store/g7g6xfiv7091zjawylfxkx57zns3x4rk-gitlab-env-16.3.1/lib/ruby/gems/3.0.0/gems/rake-13.0.6/exe/rake:27:in `<top (required)>'
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: Tasks: TOP => db:migrate
Sep 14 16:46:15 blue n2qvbw21s2rf3xbwrl4bny7x5kv4ra74-gitlab-db-config[46952]: (See full trace by running task with --trace)
Sep 14 16:46:15 blue systemd[1]: gitlab-db-config.service: Main process exited, code=exited, status=1/FAILURE
Sep 14 16:46:15 blue systemd[1]: gitlab-db-config.service: Failed with result 'exit-code'.
Sep 14 16:46:15 blue systemd[1]: Failed to start gitlab-db-config.service.
Sep 14 16:46:15 blue systemd[1]: gitlab-db-config.service: Consumed 11.658s CPU time, received 999.3K IP traffic, sent 96.7K IP traffic.
Sep 14 16:46:15 blue systemd[1]: gitlab-db-config.service: Scheduled restart job, restart counter is at 2.
Sep 14 16:46:15 blue systemd[1]: Stopped gitlab-db-config.service.
Sep 14 16:46:15 blue systemd[1]: gitlab-db-config.service: Consumed 11.658s CPU time, received 999.3K IP traffic, sent 96.7K IP traffic.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Upgrade gitlab >=16.3.1
2. Kaboom

### Expected behavior

I would expect this to not happen and gitlab to start up and work as usual.

### Notify maintainers

@globin @krav @talyz @yayayayaka @yu-re-ka

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.52, NixOS, 23.11 (Tapir), 23.11.20230917.970a59b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.0`
 - nixpkgs: `/nix/store/kswx44k2ii4svvr27qlyn41jkyik889l-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255201
