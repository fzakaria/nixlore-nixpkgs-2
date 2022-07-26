From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] convos: 6.42 -> 7.02
Date: Tue, 26 Jul 2022 15:51:49 +0000
Message-ID: <176640.c1195661096@nixpkgs.nixlore.dev>
In-Reply-To: <176640@nixpkgs.nixlore.dev>
References: <176640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176640#issuecomment-1195661096
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the checkPhase is flaky. sometimes it succeeds and sometimes it fails

```
perl5.34.1-convos> running tests
perl5.34.1-convos> check flags: SHELL=/nix/store/qm2lv1gpbyn0rsfai40cbvj3h4gz69yc-bash-5.1-p16/bin/bash VERBOSE=y test
perl5.34.1-convos> PERL_DL_NONLAZY=1 "/nix/store/sn0w3f12547crckss4ybmnxmi29gpgq7-perl-5.34.1/bin/perl" "-MExtUtils::Command::MM" "-MTest::Harness" "-e" "undef *Test::Harness::Switches; test_harness(0, 'blib/lib', 'blib/arch')" t/*.t xt/*.t
perl5.34.1-convos> t/00-basic.t .......................... ok
perl5.34.1-convos> t/00_nixpkgs_module_install.t ......... ok
perl5.34.1-convos> t/backend-file-basic.t ................ ok
perl5.34.1-convos> t/backend-file-messages.t ............. 1/? Use of uninitialized value $str in substitution (s///) at /nix/store/05jx36nfib5b5dnil2f05dgvvlaxkp3x-perl5.34.1-Mojolicious-9.26/lib/perl5/site_perl/5.34.1/Mojo/Util.pm line 387.
perl5.34.1-convos> t/backend-file-messages.t ............. ok
perl5.34.1-convos> t/backend.t ........................... ok
perl5.34.1-convos> t/config.t ............................ ok
perl5.34.1-convos> t/connection.t ........................ ok
perl5.34.1-convos> t/date.t .............................. ok
perl5.34.1-convos> t/i18n-extract-l.t .................... skipped: TEST_I18N=1
perl5.34.1-convos> t/irc-basic.t ......................... ok
perl5.34.1-convos> t/irc-commands.t ...................... ok
perl5.34.1-convos> t/irc-connect-realname.t .............. ok
perl5.34.1-convos> t/irc-connect.t ....................... ok
perl5.34.1-convos> t/irc-events.t ........................ ok
perl5.34.1-convos> t/irc-message.t ....................... ok
perl5.34.1-convos> t/irc-real-servers.t .................. skipped: TEST_NETWORKS=all is not set
perl5.34.1-convos> t/irc-reconnect.t ..................... 1/?     # Connecting.
perl5.34.1-convos> t/irc-reconnect.t ..................... ok
perl5.34.1-convos> t/irc-sasl.t .......................... 1/?     # Connecting.
perl5.34.1-convos> t/irc-sasl.t .......................... ok
perl5.34.1-convos> t/irc-steal-nick.t .................... ok
perl5.34.1-convos> t/irc-v3-capabilities.t ............... ok
perl5.34.1-convos> t/log.t ............................... ok
perl5.34.1-convos> t/plugin-auth-header.t ................ [2022-07-26 15:50:40.76181] [1015] [error] {"message":"Invalid email or password. at \/build\/source\/blib\/lib\/Convos\/Controller\/User.pm line 89.\n","status":400}
perl5.34.1-convos> t/plugin-auth-header.t ................ 1/? [2022-07-26 15:50:40.78670] [1015] [error] [fallback] [Convos::Controller::Events] Need to log in first.
perl5.34.1-convos>     #   Failed test 'exact match for JSON Pointer "/user/email"'
perl5.34.1-convos>     #   at t/plugin-auth-header.t line 32.
perl5.34.1-convos>     #          got: undef
perl5.34.1-convos>     #     expected: 'admin@convos.chat'
perl5.34.1-convos>     # Looks like you failed 1 test of 14.
perl5.34.1-convos> #   Failed test 'admin is required'
perl5.34.1-convos> #   at t/plugin-auth-header.t line 34.
perl5.34.1-convos> [2022-07-26 15:50:40.80893] [1015] [error] {"message":"Invalid email or password. at \/build\/source\/blib\/lib\/Convos\/Controller\/User.pm line 89.\n","status":400}
perl5.34.1-convos> [2022-07-26 15:50:40.81806] [1015] [error] {"message":"Invalid email or password. at \/build\/source\/blib\/lib\/Convos\/Controller\/User.pm line 89.\n","status":400}
perl5.34.1-convos> t/plugin-auth-header.t ................ 4/? # Looks like you failed 1 test of 4.
perl5.34.1-convos> t/plugin-auth-header.t ................ Dubious, test returned 1 (wstat 256, 0x100)
perl5.34.1-convos> Failed 1/4 subtests
perl5.34.1-convos> t/plugin-auth-ldap.t .................. skipped: CONVOS_AUTH_LDAP_URL=...
perl5.34.1-convos> t/plugin-bot-calc.t ................... skipped: TEST_BOT=1
perl5.34.1-convos> t/plugin-bot-core.t ................... skipped: TEST_BOT=1
perl5.34.1-convos> t/plugin-bot-facts.t .................. skipped: TEST_BOT=1
perl5.34.1-convos> t/plugin-bot-hailo.t .................. skipped: TEST_BOT=1
perl5.34.1-convos> t/plugin-bot-join-part.t .............. skipped: TEST_BOT=1
perl5.34.1-convos> t/plugin-bot-karma.t .................. skipped: TEST_BOT=1
perl5.34.1-convos> t/plugin-bot-spool.t .................. skipped: TEST_BOT=1
perl5.34.1-convos> t/plugin-bot.t ........................ skipped: TEST_BOT=1
perl5.34.1-convos> t/production-resources.t .............. ok
perl5.34.1-convos> t/queue.t ............................. ok
perl5.34.1-convos> t/selenium-add-remove-conversation.t .. skipped: ./script/convos cpanm Test::Mojo::Role::Selenium
perl5.34.1-convos> t/selenium-register-login.t ........... skipped: ./script/convos cpanm Test::Mojo::Role::Selenium
perl5.34.1-convos> t/start.t ............................. ok
perl5.34.1-convos> t/user.t .............................. ok
perl5.34.1-convos> t/util-generate-cert.t ................ ok
perl5.34.1-convos> t/util.t .............................. ok
perl5.34.1-convos> t/version.t ........................... skipped: TEST_ALL=1
perl5.34.1-convos> t/web-admin.t ......................... ok
perl5.34.1-convos> t/web-base-url.t ...................... ok
perl5.34.1-convos> t/web-basic.t ......................... skipped: $ NODE_ENV=development npm run build
perl5.34.1-convos> t/web-cms-links.t ..................... skipped: CONVOS_HOME=$HOME/.local/share/convos
perl5.34.1-convos> t/web-cms.t ........................... ok
perl5.34.1-convos> t/web-connection-profiles.t ........... ok
perl5.34.1-convos> t/web-connections.t ................... ok
perl5.34.1-convos> t/web-conversation.t .................. ok
perl5.34.1-convos> t/web-embed.t ......................... ok
perl5.34.1-convos> t/web-files.t ......................... ok
perl5.34.1-convos> t/web-forced-server.t ................. ok
perl5.34.1-convos> t/web-i18n.t .......................... ok
perl5.34.1-convos> t/web-irc-events.t .................... [2022-07-26 15:50:58.70130] [1106] [error] [fallback] [Convos::Controller::Events] Need to log in first.
perl5.34.1-convos> t/web-irc-events.t .................... 8/? [2022-07-26 15:50:59.18162] [1106] [error] [xw35fKO_cMGU] [Convos::Controller::Events] Invalid method.
perl5.34.1-convos> [2022-07-26 15:50:59.18349] [1106] [error] [xw35fKO_cMGU] [Convos::Controller::Events] Invalid input.
perl5.34.1-convos> [2022-07-26 15:50:59.18470] [1106] [error] [xw35fKO_cMGU] [Convos::Controller::Events] Connection not found.
perl5.34.1-convos> [2022-07-26 15:50:59.18613] [1106] [error] [xw35fKO_cMGU] [Convos::Controller::Events] Cannot send without target. at /build/source/blib/lib/Convos/Controller/Events.pm line 113.
perl5.34.1-convos> t/web-irc-events.t .................... ok
perl5.34.1-convos> t/web-recover-password.t .............. ok
perl5.34.1-convos> t/web-register-invite-only.t .......... ok
perl5.34.1-convos> t/web-register-open-to-public.t ....... ok
perl5.34.1-convos> t/web-search.t ........................ ok
perl5.34.1-convos> t/web-themes.t ........................ ok
perl5.34.1-convos> t/web-users.t ......................... ok
perl5.34.1-convos> t/web-webhook-github.t ................ skipped: TEST_BOT=1
perl5.34.1-convos> Test Summary Report
perl5.34.1-convos> -------------------
perl5.34.1-convos> t/plugin-auth-header.t              (Wstat: 256 Tests: 4 Failed: 1)
perl5.34.1-convos>   Failed test:  2
perl5.34.1-convos>   Non-zero exit status: 1
perl5.34.1-convos> Files=60, Tests=614, 36 wallclock secs ( 0.22 usr  0.04 sys + 24.31 cusr  7.50 csys = 32.07 CPU)
perl5.34.1-convos> Result: FAIL
perl5.34.1-convos> Failed 1/60 test programs. 1/614 subtests failed.
perl5.34.1-convos> make: *** [Makefile:1084: test_dynamic] Error 255
```
