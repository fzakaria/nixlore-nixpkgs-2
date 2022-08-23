From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 15.2.2 -> 15.3.1
Date: Tue, 23 Aug 2022 04:19:52 +0000
Message-ID: <187946.c1223516817@nixpkgs.nixlore.dev>
In-Reply-To: <187946@nixpkgs.nixlore.dev>
References: <187946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187946#issuecomment-1223516817
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests are failing because ActiveRecord can't connect to the database:
```
gitlab # [   33.681234] 64x7id30wqgz5695q6gaw5x4c26qri93-gitlab-db-config[1358]: rake aborted!
gitlab # [   33.681817] 64x7id30wqgz5695q6gaw5x4c26qri93-gitlab-db-config[1358]: ActiveRecord::ConnectionNotEstablished:
gitlab # [   33.682512] 64x7id30wqgz5695q6gaw5x4c26qri93-gitlab-db-config[1358]: /nix/store/yhzmsz2rk45f9nld51x2ip4yszwqpn88-ruby2.7.6-activerecord-6.1.6.1/lib/ruby/gems/2.7.0/gems/activerecord-6.1.6.1/lib/active_record/connection_adapters/postgresql_adapter.rb:83:in `rescue in new_client'
gitlab # [   33.684075] 64x7id30wqgz5695q6gaw5x4c26qri93-gitlab-db-config[1358]: /nix/store/yhzmsz2rk45f9nld51x2ip4yszwqpn88-ruby2.7.6-activerecord-6.1.6.1/lib/ruby/gems/2.7.0/gems/activerecord-6.1.6.1/lib/active_record/connection_adapters/postgresql_adapter.rb:77:in `new_client'
gitlab # [   33.685534] 64x7id30wqgz5695q6gaw5x4c26qri93-gitlab-db-config[1358]: /nix/store/yhzmsz2rk45f9nld51x2ip4yszwqpn88-ruby2.7.6-activerecord-6.1.6.1/lib/ruby/gems/2.7.0/gems/activerecord-6.1.6.1/lib/active_record/connection_adapters/postgresql_adapter.rb:37:in `postgresql_connection'
gitlab # [   33.687053] 64x7id30wqgz5695q6gaw5x4c26qri93-gitlab-db-config[1358]: /nix/store/yhzmsz2rk45f9nld51x2ip4yszwqpn88-ruby2.7.6-activerecord-6.1.6.1/lib/ruby/gems/2.7.0/gems/activerecord-6.1.6.1/lib/active_record/connection_adapters/abstract/connection_pool.rb:882:in `public_send'
gitlab # [   33.688598] 64x7id30wqgz5695q6gaw5x4c26qri93-gitlab-db-config[1358]: /nix/store/yhzmsz2rk45f9nld51x2ip4yszwqpn88-ruby2.7.6-activerecord-6.1.6.1/lib/ruby/gems/2.7.0/gems/activerecord-6.1.6.1/lib/active_record/connection_adapters/abstract/connection_pool.rb:882:in `new_connection'
gitlab # [   33.690099] 64x7id30wqgz5695q6gaw5x4c26qri93-gitlab-db-config[1358]: /nix/store/yhzmsz2rk45f9nld51x2ip4yszwqpn88-ruby2.7.6-activerecord-6.1.6.1/lib/ruby/gems/2.7.0/gems/activerecord-6.1.6.1/lib/active_record/connection_adapters/abstract/connection_pool.rb:926:in `checkout_new_connection'
gitlab # [   33.691678] 64x7id30wqgz5695q6gaw5x4c26qri93-gitlab-db-config[1358]: /nix/store/yhzmsz2rk45f9nld51x2ip4yszwqpn88-ruby2.7.6-activerecord-6.1.6.1/lib/ruby/gems/2.7.0/gems/activerecord-6.1.6.1/lib/active_record/connection_adapters/abstract/connection_pool.rb:905:in `try_to_checkout_new_connection'
gitlab # [   33.693391] 64x7id30wqgz5695q6gaw5x4c26qri93-gitlab-db-config[1358]: /nix/store/yhzmsz2rk45f9nld51x2ip4yszwqpn88-ruby2.7.6-activerecord-6.1.6.1/lib/ruby/gems/2.7.0/gems/activerecord-6.1.6.1/lib/active_record/connection_adapters/abstract/connection_pool.rb:866:in `acquire_connection'
gitlab # [   33.694928] 64x7id30wqgz5695q6gaw5x4c26qri93-gitlab-db-config[1358]: /nix/store/yhzmsz2rk45f9nld51x2ip4yszwqpn88-ruby2.7.6-activerecord-6.1.6.1/lib/ruby/gems/2.7.0/gems/activerecord-6.1.6.1/lib/active_record/connection_adapters/abstract/connection_pool.rb:588:in `checkout'
gitlab # [   33.696467] 64x7id30wqgz5695q6gaw5x4c26qri93-gitlab-db-config[1358]: /nix/store/yhzmsz2rk45f9nld51x2ip4yszwqpn88-ruby2.7.6-activerecord-6.1.6.1/lib/ruby/gems/2.7.0/gems/activerecord-6.1.6.1/lib/active_record/connection_adapters/abstract/connection_pool.rb:428:in `connection'
gitlab # [   33.697978] 64x7id30wqgz5695q6gaw5x4c26qri93-gitlab-db-config[1358]: /nix/store/icnk0rjhllw4wbm1fvcywv1w7c09zdk1-gitlab-15.3.1/share/gitlab/lib/gitlab/database/load_balancing/load_balancer.rb:112:in `block in read_write'
gitlab # [   33.699211] 64x7id30wqgz5695q6gaw5x4c26qri93-gitlab-db-config[1358]: /nix/store/icnk0rjhllw4wbm1fvcywv1w7c09zdk1-gitlab-15.3.1/share/gitlab/lib/gitlab/database/load_balancing/load_balancer.rb:184:in `retry_with_backoff'
gitlab # [   33.700461] 64x7id30wqgz5695q6gaw5x4c26qri93-gitlab-db-config[1358]: /nix/store/icnk0rjhllw4wbm1fvcywv1w7c09zdk1-gitlab-15.3.1/share/gitlab/lib/gitlab/database/load_balancing/load_balancer.rb:111:in `read_write'
gitlab # [   33.701644] 64x7id30wqgz5695q6gaw5x4c26qri93-gitlab-db-config[1358]: /nix/store/icnk0rjhllw4wbm1fvcywv1w7c09zdk1-gitlab-15.3.1/share/gitlab/lib/gitlab/database/load_balancing/connection_proxy.rb:119:in `write_using_load_balancer'
gitlab # [   33.702900] 64x7id30wqgz5695q6gaw5x4c26qri93-gitlab-db-config[1358]: /nix/store/icnk0rjhllw4wbm1fvcywv1w7c09zdk1-gitlab-15.3.1/share/gitlab/lib/gitlab/database/load_balancing/connection_proxy.rb:89:in `method_missing'
gitlab # [   33.704252] 64x7id30wqgz5695q6gaw5x4c26qri93-gitlab-db-config[1358]: /nix/store/icnk0rjhllw4wbm1fvcywv1w7c09zdk1-gitlab-15.3.1/share/gitlab/lib/tasks/gitlab/db.rake:109:in `configure_database'
gitlab # [   33.705338] 64x7id30wqgz5695q6gaw5x4c26qri93-gitlab-db-config[1358]: /nix/store/icnk0rjhllw4wbm1fvcywv1w7c09zdk1-gitlab-15.3.1/share/gitlab/lib/tasks/gitlab/db.rake:95:in `block (3 levels) in <top (required)>'
gitlab # [   33.706498] 64x7id30wqgz5695q6gaw5x4c26qri93-gitlab-db-config[1358]: /nix/store/la8hc5h6cldpdr9ahqa53wfi3zmndr54-ruby2.7.6-sentry-ruby-core-5.1.1/lib/ruby/gems/2.7.0/gems/sentry-ruby-core-5.1.1/lib/sentry/rake.rb:26:in `execute'
gitlab # [   33.707754] 64x7id30wqgz5695q6gaw5x4c26qri93-gitlab-db-config[1358]: /nix/store/hj7fh03mpip61hh79dwv2v82wngcg4db-gitlab-env-15.3.1/lib/ruby/gems/2.7.0/gems/rake-13.0.6/exe/rake:27:in `<top (required)>'
gitlab # [   33.709086] 64x7id30wqgz5695q6gaw5x4c26qri93-gitlab-db-config[1358]: Caused by:
gitlab # [   33.709568] 64x7id30wqgz5695q6gaw5x4c26qri93-gitlab-db-config[1358]: PG::ConnectionBad:
...
```
But Postgres is up, and `gitlab-postgresql` was able to connect to it just fine:
```
gitlab # [    6.615603] postgres[1296]: [1296] LOG:  starting PostgreSQL 14.4 on aarch64-unknown-linux-gnu, compiled by gcc (GCC) 9.5.0, 64-bit
gitlab # [    6.617029] postgres[1296]: [1296] LOG:  listening on IPv6 address "::1", port 5432
gitlab # [    6.617887] postgres[1296]: [1296] LOG:  listening on IPv4 address "127.0.0.1", port 5432
gitlab # [    6.618581] postgres[1296]: [1296] LOG:  listening on Unix socket "/run/postgresql/.s.PGSQL.5432"
gitlab # [    6.620219] postgres[1300]: [1300] LOG:  database system was shut down at 2022-08-23 03:50:22 GMT
gitlab # [    6.623053] postgres[1296]: [1296] LOG:  database system is ready to accept connections
(finished: waiting for unit gitaly.service, in 8.16 seconds)
gitlab: waiting for unit gitlab-workhorse.service
gitlab # [    6.771547] postgresql-post-start[1318]: CREATE ROLE
gitlab # [    6.771978] systemd[1]: Started PostgreSQL Server.
gitlab # [    7.044878] systemd[1]: Starting gitlab-postgresql.service...
(finished: waiting for unit gitlab-workhorse.service, in 0.29 seconds)
gitlab: waiting for unit gitlab-mailroom.service
(finished: waiting for unit gitlab-mailroom.service, in 0.02 seconds)
gitlab: waiting for unit gitlab.service
gitlab # [    7.122377] gitlab-postgresql-start[1334]: CREATE DATABASE
gitlab # [    7.543483] gitlab-postgresql-start[1347]: CREATE EXTENSION
gitlab # [    7.596822] gitlab-postgresql-start[1354]: CREATE EXTENSION
gitlab # [    7.612455] systemd[1]: Finished gitlab-postgresql.service.
```
If anyone happens to have any idea what could possibly be going on, please let me know. If not, I'm going to edit this PR to bump us to 15.2.3 in 12 hours from now, so we can get this security fix merged ASAP -- we can figure out 15.3.z later.
