From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.9.19 -> 0.9.20
Date: Sat, 29 Aug 2020 09:37:55 +0000
Message-ID: <96516.c683265497@nixpkgs.nixlore.dev>
In-Reply-To: <96516@nixpkgs.nixlore.dev>
References: <96516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96516#issuecomment-683265497
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With 081d174a56f5516e604dd89f2fff13f22fce4508, the build is broken due to failing tests also for me:

full output of `nix-build -I nixpkgs=. -A xonsh` (click to expand)
```
these derivations will be built:
  /nix/store/lbdnd78na57r5b2hgkq5adhqgcgsr77k-xonsh-0.9.20.drv
building '/nix/store/lbdnd78na57r5b2hgkq5adhqgcgsr77k-xonsh-0.9.20.drv'...
bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
Sourcing python-recompile-bytecode-hook.sh
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing setuptools-check-hook
unpacking sources
unpacking source archive /nix/store/f4r6cwxd78dnhbh5w6k239i1lj0lhg2s-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/xontrib/whole_word_jumping.py
patching sources
patching script interpreter paths in .
./xonsh/ply/test/cleanup.sh: interpreter directive changed from "/bin/sh" to "/nix/store/npfsrhkjww5q7sax7p7ijcrj3wlbrxn7-bash-4.4-p23/bin/sh"
./xonsh/ply/example/classcalc/calc.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/3pprxyshd78a4y90hrj3y3wn8w8vinqb-python3-3.8.5/bin/python"
./xonsh/ply/example/cleanup.sh: interpreter directive changed from "/bin/sh" to "/nix/store/npfsrhkjww5q7sax7p7ijcrj3wlbrxn7-bash-4.4-p23/bin/sh"
./xonsh/ply/example/newclasscalc/calc.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/3pprxyshd78a4y90hrj3y3wn8w8vinqb-python3-3.8.5/bin/python"
./xonsh/ply/example/yply/yply.py: interpreter directive changed from "/usr/local/bin/python" to "/nix/store/3pprxyshd78a4y90hrj3y3wn8w8vinqb-python3-3.8.5/bin/python"
./scripts/xon.sh: interpreter directive changed from "/bin/sh" to "/nix/store/npfsrhkjww5q7sax7p7ijcrj3wlbrxn7-bash-4.4-p23/bin/sh"
./scripts/xon.she: interpreter directive changed from "/bin/sh" to "/nix/store/npfsrhkjww5q7sax7p7ijcrj3wlbrxn7-bash-4.4-p23/bin/sh"
./xonsh-in-docker.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/3pprxyshd78a4y90hrj3y3wn8w8vinqb-python3-3.8.5/bin/python3"
./amalgamate.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/3pprxyshd78a4y90hrj3y3wn8w8vinqb-python3-3.8.5/bin/python3"
./tests/bin/cat: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/3pprxyshd78a4y90hrj3y3wn8w8vinqb-python3-3.8.5/bin/python3"
./tests/bin/pwd: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/3pprxyshd78a4y90hrj3y3wn8w8vinqb-python3-3.8.5/bin/python3"
./tests/bin/wc: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/3pprxyshd78a4y90hrj3y3wn8w8vinqb-python3-3.8.5/bin/python3"
./setup.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/3pprxyshd78a4y90hrj3y3wn8w8vinqb-python3-3.8.5/bin/python3"
configuring
no configure script, doing nothing
building
Executing setuptoolsBuildPhase
                           ╓██▄
                          ╙██▀██╕
                         ▐██4Φ█▀█▌
                       ²██▄███▀██^██
                     -███╩▀ " ╒▄█████▀█
                      ║██▀▀W╤▄▀ ▐║█╘ ╝█
                 ▄m▀%Φ▀▀  ╝*"    ,α█████▓▄,▄▀Γ"▀╕
                 "▀██¼"     ▄═╦█╟║█▀ ╓ `^`   ,▄ ╢╕
                  ,▀╫M█▐j╓╟▀ ╔▓▄█▀  '║ ╔    ╣║▌  ▀▄
               ▄m▀▀███╬█╝▀  █▀^      "ÜM  j▐╟╫╨▒   ╙▀≡═╤═m▀╗
               █æsæ╓  ╕, ,▄Ä   ▐'╕H   LU  ║║╠╫Å^2=⌐         █
            ▄æ%Å███╠█ª╙▄█▀      $1╙       ║║╟╫╩*T▄           ▌
           ╙╗%▄,╦██▌█▌█╢M         ╕      M║║║║█═⌐ⁿ"^         ╫
             ╙╣▀████@█░█    ▌╕╕   `      ▌║▐▐║█D═≈⌐¬ⁿ      s ║⌐
               ╙╬███▓║█`     ▌╚     ╕   ╕▌║▐▐╣▌⌐*▒▒Dù`       ▐▌
                ╙╬██╨U█      ╟      $ ▌ ▌▌▐▐▐M█▄═≤⌐%       ╓⌐ ▌
                 ║║█▄▌║             ╟ ▌ ▌M▐▐▐M█▀▒▒▒22,       ▐▌
                  ███╙^▌            ║ ▌ ⌐M▐▐▐M█≤⌐⌐¬──        ▐M
                  ║██ ▌╙   ╓       H║ ▌╒ M║▐▐M█"^^^^^"ⁿ      ║
                   ██╕╙@▓   ╕      ▌║ H'  ║▐▐▐█══=.,,,       █
                   ╙█▓╔╚╚█     ╠   ▌└╒ ▌▐ ╚║║║▀****ⁿ -      ╓▌
                    ╙█▌¼V╚▌   ▌  ╕ ▌ ║╒ ║ ▌▒╠█▀≤≤≤≤≤⌐       █
                     ╙█▌╔█╚▌     ┘ M ▌║ ╫ UUM██J^^"        ▐▌
                      ╙██╙█╙▌  ╕$j  ▐⌐▌ ▌║╝╟█Å%%%≈═        █
                       ╙╣█╣█^▌ ╠║▐  ║ ▌▐.DU██^[""ⁿ       -╒▌
                         ▀█▄█`▌ ░M▀ ▌▐ Å£╝╝█╜%≈═╓""w   ⁿ⌐ █
                          `▀▄▀`▌ ▌█▐⌐║▐UW╖██%≤═░*─    =z ▄Γ
                            ╙██╙▄▌█  ▌Å╛╣██╨%╤ƒⁿ=    -` ▄┘
                              █▌╢▓▌▌ W £6█╤,"ⁿ `   ▄≡▀▀▀
                               █"█▌▌╟Å╓█╓█▀%`    ▄▀
                               ╙▌██`▒U▓U█%╗*     █
                                ▌╫║ ▌ÅÅ║▀╛¬`      `"█
                                ▌╫  ╫╟ █▄     ~╦%▒╥4^
                                ▌▌  "M█ `▀╕ X╕"╗▄▀^
                                █▌   ╓M   ╙▀e▀▀^
                                ╙██▄▄▀
                                  ^^

running bdist_wheel
running build
running build_py
Building lexer and parser tables.
Generating LALR tables
WARNING: 779 shift/reduce conflicts
WARNING: 138 reduce/reduce conflicts
WARNING: reduce/reduce conflict in state 20 resolved using rule (test_or_star_expr -> test)
WARNING: rejected rule (testlist -> test) in state 20
WARNING: reduce/reduce conflict in state 351 resolved using rule (test_or_star_expr -> test)
WARNING: rejected rule (testlist -> test) in state 351
WARNING: reduce/reduce conflict in state 376 resolved using rule (string_literal -> string_tok)
WARNING: rejected rule (subproc_arg_part -> string_tok) in state 376
WARNING: reduce/reduce conflict in state 1021 resolved using rule (subproc_atom -> at_lparen_tok testlist_comp RPAREN)
WARNING: rejected rule (subproc_arg_part -> at_lparen_tok testlist_comp RPAREN) in state 1021
WARNING: reduce/reduce conflict in state 1022 resolved using rule (subproc_atom -> atdollar_lparen_tok subproc RPAREN)
WARNING: rejected rule (subproc_arg_part -> atdollar_lparen_tok subproc RPAREN) in state 1022
WARNING: reduce/reduce conflict in state 1216 resolved using rule (subproc_atom -> atdollar_lparen_tok subproc bang_tok RPAREN)
WARNING: rejected rule (subproc_arg_part -> atdollar_lparen_tok subproc bang_tok RPAREN) in state 1216
WARNING: reduce/reduce conflict in state 1272 resolved using rule (subproc_atom -> atdollar_lparen_tok subproc bang_tok nocloser rparen_tok)
WARNING: rejected rule (subproc_arg_part -> atdollar_lparen_tok subproc bang_tok nocloser rparen_tok) in state 1272
WARNING: reduce/reduce conflict in state 1413 resolved using rule (nodedent -> INDENT any_dedent_toks DEDENT)
WARNING: rejected rule (any_dedent_tok -> DEDENT) in state 1413
Amalgamating xonsh
  excluding {'fs',
 'jupyter_kernel',
 'jupyter_shell',
 'macutils',
 'parser_table',
 'parser_test_table',
 'pyghooks',
 'pygments_cache',
 'pytest_plugin',
 'winutils',
 'wizard'}
  collapsed 40 modules
Amalgamating xonsh.completers
  excluding None
  collapsed 14 modules
Amalgamating xonsh.history
  excluding None
  collapsed 5 modules
Amalgamating xonsh.prompt
  excluding None
  collapsed 7 modules
fatal: not a git repository (or any of the parent directories): .git
failed to find git tags
creating build
creating build/lib
creating build/lib/xonsh
copying xonsh/style_tools.py -> build/lib/xonsh
copying xonsh/lazyasd.py -> build/lib/xonsh
copying xonsh/wizard.py -> build/lib/xonsh
copying xonsh/imphooks.py -> build/lib/xonsh
copying xonsh/lazyimps.py -> build/lib/xonsh
copying xonsh/parser.py -> build/lib/xonsh
copying xonsh/jupyter_kernel.py -> build/lib/xonsh
copying xonsh/shell.py -> build/lib/xonsh
copying xonsh/base_shell.py -> build/lib/xonsh
copying xonsh/fs.py -> build/lib/xonsh
copying xonsh/events.py -> build/lib/xonsh
copying xonsh/ansi_colors.py -> build/lib/xonsh
copying xonsh/lazyjson.py -> build/lib/xonsh
copying xonsh/lexer.py -> build/lib/xonsh
copying xonsh/openpy.py -> build/lib/xonsh
copying xonsh/codecache.py -> build/lib/xonsh
copying xonsh/__init__.py -> build/lib/xonsh
copying xonsh/xonfig.py -> build/lib/xonsh
copying xonsh/dumb_shell.py -> build/lib/xonsh
copying xonsh/completer.py -> build/lib/xonsh
copying xonsh/winutils.py -> build/lib/xonsh
copying xonsh/xontribs.py -> build/lib/xonsh
copying xonsh/dirstack.py -> build/lib/xonsh
copying xonsh/tools.py -> build/lib/xonsh
copying xonsh/built_ins.py -> build/lib/xonsh
copying xonsh/aliases.py -> build/lib/xonsh
copying xonsh/pygments_cache.py -> build/lib/xonsh
copying xonsh/jobs.py -> build/lib/xonsh
copying xonsh/environ.py -> build/lib/xonsh
copying xonsh/main.py -> build/lib/xonsh
copying xonsh/ast.py -> build/lib/xonsh
copying xonsh/foreign_shells.py -> build/lib/xonsh
copying xonsh/timings.py -> build/lib/xonsh
copying xonsh/__main__.py -> build/lib/xonsh
copying xonsh/jupyter_shell.py -> build/lib/xonsh
copying xonsh/readline_shell.py -> build/lib/xonsh
copying xonsh/__amalgam__.py -> build/lib/xonsh
copying xonsh/contexts.py -> build/lib/xonsh
copying xonsh/commands_cache.py -> build/lib/xonsh
copying xonsh/inspectors.py -> build/lib/xonsh
copying xonsh/tokenize.py -> build/lib/xonsh
copying xonsh/diff_history.py -> build/lib/xonsh
copying xonsh/pretty.py -> build/lib/xonsh
copying xonsh/tracer.py -> build/lib/xonsh
copying xonsh/parser_table.py -> build/lib/xonsh
copying xonsh/platform.py -> build/lib/xonsh
copying xonsh/execer.py -> build/lib/xonsh
copying xonsh/jsonutils.py -> build/lib/xonsh
copying xonsh/color_tools.py -> build/lib/xonsh
copying xonsh/pytest_plugin.py -> build/lib/xonsh
copying xonsh/macutils.py -> build/lib/xonsh
copying xonsh/proc.py -> build/lib/xonsh
copying xonsh/pyghooks.py -> build/lib/xonsh
creating build/lib/xonsh/ply
creating build/lib/xonsh/ply/ply
copying xonsh/ply/ply/ygen.py -> build/lib/xonsh/ply/ply
copying xonsh/ply/ply/__init__.py -> build/lib/xonsh/ply/ply
copying xonsh/ply/ply/cpp.py -> build/lib/xonsh/ply/ply
copying xonsh/ply/ply/lex.py -> build/lib/xonsh/ply/ply
copying xonsh/ply/ply/ctokens.py -> build/lib/xonsh/ply/ply
copying xonsh/ply/ply/yacc.py -> build/lib/xonsh/ply/ply
creating build/lib/xonsh/ptk_shell
copying xonsh/ptk_shell/shell.py -> build/lib/xonsh/ptk_shell
copying xonsh/ptk_shell/__init__.py -> build/lib/xonsh/ptk_shell
copying xonsh/ptk_shell/completer.py -> build/lib/xonsh/ptk_shell
copying xonsh/ptk_shell/history.py -> build/lib/xonsh/ptk_shell
copying xonsh/ptk_shell/key_bindings.py -> build/lib/xonsh/ptk_shell
creating build/lib/xonsh/ptk2
copying xonsh/ptk2/shell.py -> build/lib/xonsh/ptk2
copying xonsh/ptk2/__init__.py -> build/lib/xonsh/ptk2
copying xonsh/ptk2/completer.py -> build/lib/xonsh/ptk2
copying xonsh/ptk2/history.py -> build/lib/xonsh/ptk2
copying xonsh/ptk2/key_bindings.py -> build/lib/xonsh/ptk2
creating build/lib/xonsh/parsers
copying xonsh/parsers/__init__.py -> build/lib/xonsh/parsers
copying xonsh/parsers/v38.py -> build/lib/xonsh/parsers
copying xonsh/parsers/fstring_adaptor.py -> build/lib/xonsh/parsers
copying xonsh/parsers/context_check.py -> build/lib/xonsh/parsers
copying xonsh/parsers/base.py -> build/lib/xonsh/parsers
copying xonsh/parsers/v36.py -> build/lib/xonsh/parsers
creating build/lib/xonsh/xoreutils
copying xonsh/xoreutils/yes.py -> build/lib/xonsh/xoreutils
copying xonsh/xoreutils/cat.py -> build/lib/xonsh/xoreutils
copying xonsh/xoreutils/uptime.py -> build/lib/xonsh/xoreutils
copying xonsh/xoreutils/__init__.py -> build/lib/xonsh/xoreutils
copying xonsh/xoreutils/echo.py -> build/lib/xonsh/xoreutils
copying xonsh/xoreutils/which.py -> build/lib/xonsh/xoreutils
copying xonsh/xoreutils/pwd.py -> build/lib/xonsh/xoreutils
copying xonsh/xoreutils/_which.py -> build/lib/xonsh/xoreutils
copying xonsh/xoreutils/tee.py -> build/lib/xonsh/xoreutils
copying xonsh/xoreutils/util.py -> build/lib/xonsh/xoreutils
copying xonsh/xoreutils/tty.py -> build/lib/xonsh/xoreutils
copying xonsh/xoreutils/ulimit.py -> build/lib/xonsh/xoreutils
copying xonsh/xoreutils/umask.py -> build/lib/xonsh/xoreutils
package init file 'xontrib/__init__.py' not found (or not a regular file)
creating build/lib/xontrib
copying xontrib/bashisms.py -> build/lib/xontrib
copying xontrib/autovox.py -> build/lib/xontrib
copying xontrib/whole_word_jumping.py -> build/lib/xontrib
copying xontrib/distributed.py -> build/lib/xontrib
copying xontrib/mplhooks.py -> build/lib/xontrib
copying xontrib/free_cwd.py -> build/lib/xontrib
copying xontrib/pdb.py -> build/lib/xontrib
copying xontrib/coreutils.py -> build/lib/xontrib
copying xontrib/abbrevs.py -> build/lib/xontrib
copying xontrib/mpl.py -> build/lib/xontrib
copying xontrib/vox.py -> build/lib/xontrib
copying xontrib/voxapi.py -> build/lib/xontrib
creating build/lib/xonsh/completers
copying xonsh/completers/pip.py -> build/lib/xonsh/completers
copying xonsh/completers/_aliases.py -> build/lib/xonsh/completers
copying xonsh/completers/dirs.py -> build/lib/xonsh/completers
copying xonsh/completers/__init__.py -> build/lib/xonsh/completers
copying xonsh/completers/xompletions.py -> build/lib/xonsh/completers
copying xonsh/completers/completer.py -> build/lib/xonsh/completers
copying xonsh/completers/bash_completion.py -> build/lib/xonsh/completers
copying xonsh/completers/tools.py -> build/lib/xonsh/completers
copying xonsh/completers/commands.py -> build/lib/xonsh/completers
copying xonsh/completers/path.py -> build/lib/xonsh/completers
copying xonsh/completers/init.py -> build/lib/xonsh/completers
copying xonsh/completers/base.py -> build/lib/xonsh/completers
copying xonsh/completers/__amalgam__.py -> build/lib/xonsh/completers
copying xonsh/completers/man.py -> build/lib/xonsh/completers
copying xonsh/completers/python.py -> build/lib/xonsh/completers
copying xonsh/completers/bash.py -> build/lib/xonsh/completers
creating build/lib/xonsh/history
copying xonsh/history/dummy.py -> build/lib/xonsh/history
copying xonsh/history/json.py -> build/lib/xonsh/history
copying xonsh/history/__init__.py -> build/lib/xonsh/history
copying xonsh/history/sqlite.py -> build/lib/xonsh/history
copying xonsh/history/main.py -> build/lib/xonsh/history
copying xonsh/history/base.py -> build/lib/xonsh/history
copying xonsh/history/__amalgam__.py -> build/lib/xonsh/history
creating build/lib/xonsh/prompt
copying xonsh/prompt/times.py -> build/lib/xonsh/prompt
copying xonsh/prompt/gitstatus.py -> build/lib/xonsh/prompt
copying xonsh/prompt/__init__.py -> build/lib/xonsh/prompt
copying xonsh/prompt/vc.py -> build/lib/xonsh/prompt
copying xonsh/prompt/cwd.py -> build/lib/xonsh/prompt
copying xonsh/prompt/base.py -> build/lib/xonsh/prompt
copying xonsh/prompt/__amalgam__.py -> build/lib/xonsh/prompt
copying xonsh/prompt/job.py -> build/lib/xonsh/prompt
copying xonsh/prompt/env.py -> build/lib/xonsh/prompt
creating build/lib/xonsh/lib
copying xonsh/lib/collections.py -> build/lib/xonsh/lib
copying xonsh/lib/__init__.py -> build/lib/xonsh/lib
copying xonsh/lib/itertools.py -> build/lib/xonsh/lib
creating build/lib/xonsh/webconfig
copying xonsh/webconfig/__init__.py -> build/lib/xonsh/webconfig
copying xonsh/webconfig/main.py -> build/lib/xonsh/webconfig
copying xonsh/webconfig/__main__.py -> build/lib/xonsh/webconfig
creating build/lib/xonsh/vended_ptk
creating build/lib/xonsh/vended_ptk/wcwidth
copying xonsh/vended_ptk/wcwidth/__init__.py -> build/lib/xonsh/vended_ptk/wcwidth
copying xonsh/vended_ptk/wcwidth/table_wide.py -> build/lib/xonsh/vended_ptk/wcwidth
copying xonsh/vended_ptk/wcwidth/wcwidth.py -> build/lib/xonsh/vended_ptk/wcwidth
copying xonsh/vended_ptk/wcwidth/table_zero.py -> build/lib/xonsh/vended_ptk/wcwidth
copying xonsh/vended_ptk/wcwidth/unicode_versions.py -> build/lib/xonsh/vended_ptk/wcwidth
creating build/lib/xonsh/vended_ptk/prompt_toolkit
copying xonsh/vended_ptk/prompt_toolkit/data_structures.py -> build/lib/xonsh/vended_ptk/prompt_toolkit
copying xonsh/vended_ptk/prompt_toolkit/cache.py -> build/lib/xonsh/vended_ptk/prompt_toolkit
copying xonsh/vended_ptk/prompt_toolkit/mouse_events.py -> build/lib/xonsh/vended_ptk/prompt_toolkit
copying xonsh/vended_ptk/prompt_toolkit/buffer.py -> build/lib/xonsh/vended_ptk/prompt_toolkit
copying xonsh/vended_ptk/prompt_toolkit/token.py -> build/lib/xonsh/vended_ptk/prompt_toolkit
copying xonsh/vended_ptk/prompt_toolkit/renderer.py -> build/lib/xonsh/vended_ptk/prompt_toolkit
copying xonsh/vended_ptk/prompt_toolkit/utils.py -> build/lib/xonsh/vended_ptk/prompt_toolkit
copying xonsh/vended_ptk/prompt_toolkit/__init__.py -> build/lib/xonsh/vended_ptk/prompt_toolkit
copying xonsh/vended_ptk/prompt_toolkit/log.py -> build/lib/xonsh/vended_ptk/prompt_toolkit
copying xonsh/vended_ptk/prompt_toolkit/patch_stdout.py -> build/lib/xonsh/vended_ptk/prompt_toolkit
copying xonsh/vended_ptk/prompt_toolkit/validation.py -> build/lib/xonsh/vended_ptk/prompt_toolkit
copying xonsh/vended_ptk/prompt_toolkit/history.py -> build/lib/xonsh/vended_ptk/prompt_toolkit
copying xonsh/vended_ptk/prompt_toolkit/document.py -> build/lib/xonsh/vended_ptk/prompt_toolkit
copying xonsh/vended_ptk/prompt_toolkit/auto_suggest.py -> build/lib/xonsh/vended_ptk/prompt_toolkit
copying xonsh/vended_ptk/prompt_toolkit/enums.py -> build/lib/xonsh/vended_ptk/prompt_toolkit
copying xonsh/vended_ptk/prompt_toolkit/selection.py -> build/lib/xonsh/vended_ptk/prompt_toolkit
copying xonsh/vended_ptk/prompt_toolkit/search.py -> build/lib/xonsh/vended_ptk/prompt_toolkit
copying xonsh/vended_ptk/prompt_toolkit/win32_types.py -> build/lib/xonsh/vended_ptk/prompt_toolkit
copying xonsh/vended_ptk/prompt_toolkit/keys.py -> build/lib/xonsh/vended_ptk/prompt_toolkit
creating build/lib/xonsh/vended_ptk/prompt_toolkit/eventloop
copying xonsh/vended_ptk/prompt_toolkit/eventloop/dummy_contextvars.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/eventloop
copying xonsh/vended_ptk/prompt_toolkit/eventloop/async_context_manager.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/eventloop
copying xonsh/vended_ptk/prompt_toolkit/eventloop/utils.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/eventloop
copying xonsh/vended_ptk/prompt_toolkit/eventloop/__init__.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/eventloop
copying xonsh/vended_ptk/prompt_toolkit/eventloop/inputhook.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/eventloop
copying xonsh/vended_ptk/prompt_toolkit/eventloop/win32.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/eventloop
copying xonsh/vended_ptk/prompt_toolkit/eventloop/async_generator.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/eventloop
creating build/lib/xonsh/vended_ptk/prompt_toolkit/widgets
copying xonsh/vended_ptk/prompt_toolkit/widgets/toolbars.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/widgets
copying xonsh/vended_ptk/prompt_toolkit/widgets/__init__.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/widgets
copying xonsh/vended_ptk/prompt_toolkit/widgets/base.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/widgets
copying xonsh/vended_ptk/prompt_toolkit/widgets/dialogs.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/widgets
copying xonsh/vended_ptk/prompt_toolkit/widgets/menus.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/widgets
creating build/lib/xonsh/vended_ptk/prompt_toolkit/input
copying xonsh/vended_ptk/prompt_toolkit/input/ansi_escape_sequences.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/input
copying xonsh/vended_ptk/prompt_toolkit/input/win32_pipe.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/input
copying xonsh/vended_ptk/prompt_toolkit/input/posix_pipe.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/input
copying xonsh/vended_ptk/prompt_toolkit/input/__init__.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/input
copying xonsh/vended_ptk/prompt_toolkit/input/vt100.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/input
copying xonsh/vended_ptk/prompt_toolkit/input/defaults.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/input
copying xonsh/vended_ptk/prompt_toolkit/input/base.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/input
copying xonsh/vended_ptk/prompt_toolkit/input/typeahead.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/input
copying xonsh/vended_ptk/prompt_toolkit/input/win32.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/input
copying xonsh/vended_ptk/prompt_toolkit/input/posix_utils.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/input
copying xonsh/vended_ptk/prompt_toolkit/input/vt100_parser.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/input
creating build/lib/xonsh/vended_ptk/prompt_toolkit/clipboard
copying xonsh/vended_ptk/prompt_toolkit/clipboard/__init__.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/clipboard
copying xonsh/vended_ptk/prompt_toolkit/clipboard/in_memory.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/clipboard
copying xonsh/vended_ptk/prompt_toolkit/clipboard/base.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/clipboard
copying xonsh/vended_ptk/prompt_toolkit/clipboard/pyperclip.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/clipboard
creating build/lib/xonsh/vended_ptk/prompt_toolkit/contrib
copying xonsh/vended_ptk/prompt_toolkit/contrib/__init__.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/contrib
creating build/lib/xonsh/vended_ptk/prompt_toolkit/application
copying xonsh/vended_ptk/prompt_toolkit/application/dummy.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/application
copying xonsh/vended_ptk/prompt_toolkit/application/__init__.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/application
copying xonsh/vended_ptk/prompt_toolkit/application/application.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/application
copying xonsh/vended_ptk/prompt_toolkit/application/run_in_terminal.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/application
copying xonsh/vended_ptk/prompt_toolkit/application/current.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/application
creating build/lib/xonsh/vended_ptk/prompt_toolkit/styles
copying xonsh/vended_ptk/prompt_toolkit/styles/named_colors.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/styles
copying xonsh/vended_ptk/prompt_toolkit/styles/style.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/styles
copying xonsh/vended_ptk/prompt_toolkit/styles/__init__.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/styles
copying xonsh/vended_ptk/prompt_toolkit/styles/pygments.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/styles
copying xonsh/vended_ptk/prompt_toolkit/styles/defaults.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/styles
copying xonsh/vended_ptk/prompt_toolkit/styles/base.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/styles
copying xonsh/vended_ptk/prompt_toolkit/styles/style_transformation.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/styles
creating build/lib/xonsh/vended_ptk/prompt_toolkit/completion
copying xonsh/vended_ptk/prompt_toolkit/completion/__init__.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/completion
copying xonsh/vended_ptk/prompt_toolkit/completion/fuzzy_completer.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/completion
copying xonsh/vended_ptk/prompt_toolkit/completion/filesystem.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/completion
copying xonsh/vended_ptk/prompt_toolkit/completion/word_completer.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/completion
copying xonsh/vended_ptk/prompt_toolkit/completion/base.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/completion
copying xonsh/vended_ptk/prompt_toolkit/completion/nested.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/completion
creating build/lib/xonsh/vended_ptk/prompt_toolkit/output
copying xonsh/vended_ptk/prompt_toolkit/output/conemu.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/output
copying xonsh/vended_ptk/prompt_toolkit/output/windows10.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/output
copying xonsh/vended_ptk/prompt_toolkit/output/__init__.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/output
copying xonsh/vended_ptk/prompt_toolkit/output/color_depth.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/output
copying xonsh/vended_ptk/prompt_toolkit/output/vt100.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/output
copying xonsh/vended_ptk/prompt_toolkit/output/defaults.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/output
copying xonsh/vended_ptk/prompt_toolkit/output/base.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/output
copying xonsh/vended_ptk/prompt_toolkit/output/win32.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/output
creating build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding
copying xonsh/vended_ptk/prompt_toolkit/key_binding/key_processor.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding
copying xonsh/vended_ptk/prompt_toolkit/key_binding/__init__.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding
copying xonsh/vended_ptk/prompt_toolkit/key_binding/defaults.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding
copying xonsh/vended_ptk/prompt_toolkit/key_binding/vi_state.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding
copying xonsh/vended_ptk/prompt_toolkit/key_binding/digraphs.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding
copying xonsh/vended_ptk/prompt_toolkit/key_binding/key_bindings.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding
copying xonsh/vended_ptk/prompt_toolkit/key_binding/emacs_state.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding
creating build/lib/xonsh/vended_ptk/prompt_toolkit/formatted_text
copying xonsh/vended_ptk/prompt_toolkit/formatted_text/utils.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/formatted_text
copying xonsh/vended_ptk/prompt_toolkit/formatted_text/__init__.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/formatted_text
copying xonsh/vended_ptk/prompt_toolkit/formatted_text/html.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/formatted_text
copying xonsh/vended_ptk/prompt_toolkit/formatted_text/pygments.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/formatted_text
copying xonsh/vended_ptk/prompt_toolkit/formatted_text/base.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/formatted_text
copying xonsh/vended_ptk/prompt_toolkit/formatted_text/ansi.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/formatted_text
creating build/lib/xonsh/vended_ptk/prompt_toolkit/lexers
copying xonsh/vended_ptk/prompt_toolkit/lexers/__init__.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/lexers
copying xonsh/vended_ptk/prompt_toolkit/lexers/pygments.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/lexers
copying xonsh/vended_ptk/prompt_toolkit/lexers/base.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/lexers
creating build/lib/xonsh/vended_ptk/prompt_toolkit/layout
copying xonsh/vended_ptk/prompt_toolkit/layout/screen.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/layout
copying xonsh/vended_ptk/prompt_toolkit/layout/dummy.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/layout
copying xonsh/vended_ptk/prompt_toolkit/layout/processors.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/layout
copying xonsh/vended_ptk/prompt_toolkit/layout/utils.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/layout
copying xonsh/vended_ptk/prompt_toolkit/layout/__init__.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/layout
copying xonsh/vended_ptk/prompt_toolkit/layout/margins.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/layout
copying xonsh/vended_ptk/prompt_toolkit/layout/controls.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/layout
copying xonsh/vended_ptk/prompt_toolkit/layout/mouse_handlers.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/layout
copying xonsh/vended_ptk/prompt_toolkit/layout/dimension.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/layout
copying xonsh/vended_ptk/prompt_toolkit/layout/layout.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/layout
copying xonsh/vended_ptk/prompt_toolkit/layout/containers.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/layout
copying xonsh/vended_ptk/prompt_toolkit/layout/menus.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/layout
creating build/lib/xonsh/vended_ptk/prompt_toolkit/shortcuts
copying xonsh/vended_ptk/prompt_toolkit/shortcuts/utils.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/shortcuts
copying xonsh/vended_ptk/prompt_toolkit/shortcuts/__init__.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/shortcuts
copying xonsh/vended_ptk/prompt_toolkit/shortcuts/prompt.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/shortcuts
copying xonsh/vended_ptk/prompt_toolkit/shortcuts/dialogs.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/shortcuts
creating build/lib/xonsh/vended_ptk/prompt_toolkit/filters
copying xonsh/vended_ptk/prompt_toolkit/filters/utils.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/filters
copying xonsh/vended_ptk/prompt_toolkit/filters/__init__.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/filters
copying xonsh/vended_ptk/prompt_toolkit/filters/app.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/filters
copying xonsh/vended_ptk/prompt_toolkit/filters/base.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/filters
copying xonsh/vended_ptk/prompt_toolkit/filters/cli.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/filters
creating build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/completers
copying xonsh/vended_ptk/prompt_toolkit/contrib/completers/system.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/completers
copying xonsh/vended_ptk/prompt_toolkit/contrib/completers/__init__.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/completers
creating build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages
copying xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages/lexer.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages
copying xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages/__init__.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages
copying xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages/validation.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages
copying xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages/compiler.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages
copying xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages/completion.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages
copying xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages/regex_parser.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages
creating build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/telnet
copying xonsh/vended_ptk/prompt_toolkit/contrib/telnet/protocol.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/telnet
copying xonsh/vended_ptk/prompt_toolkit/contrib/telnet/__init__.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/telnet
copying xonsh/vended_ptk/prompt_toolkit/contrib/telnet/log.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/telnet
copying xonsh/vended_ptk/prompt_toolkit/contrib/telnet/server.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/telnet
creating build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/ssh
copying xonsh/vended_ptk/prompt_toolkit/contrib/ssh/__init__.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/ssh
copying xonsh/vended_ptk/prompt_toolkit/contrib/ssh/server.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/ssh
creating build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
copying xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/focus.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
copying xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/vi.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
copying xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/scroll.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
copying xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/__init__.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
copying xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/auto_suggest.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
copying xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/open_in_editor.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
copying xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/basic.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
copying xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/emacs.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
copying xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/search.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
copying xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/mouse.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
copying xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/named_commands.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
copying xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/cpr.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
copying xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/completion.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
copying xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/page_navigation.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
creating build/lib/xonsh/vended_ptk/prompt_toolkit/shortcuts/progress_bar
copying xonsh/vended_ptk/prompt_toolkit/shortcuts/progress_bar/__init__.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/shortcuts/progress_bar
copying xonsh/vended_ptk/prompt_toolkit/shortcuts/progress_bar/base.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/shortcuts/progress_bar
copying xonsh/vended_ptk/prompt_toolkit/shortcuts/progress_bar/formatters.py -> build/lib/xonsh/vended_ptk/prompt_toolkit/shortcuts/progress_bar
copying xonsh/xontribs.json -> build/lib/xonsh
copying xontrib/jedi.xsh -> build/lib/xontrib
copying xontrib/prompt_ret_code.xsh -> build/lib/xontrib
copying xonsh/lib/os.xsh -> build/lib/xonsh/lib
copying xonsh/lib/subprocess.xsh -> build/lib/xonsh/lib
copying xonsh/webconfig/index.html -> build/lib/xonsh/webconfig
creating build/lib/xonsh/webconfig/js
copying xonsh/webconfig/js/app.min.js -> build/lib/xonsh/webconfig/js
copying xonsh/webconfig/js/bootstrap.min.css -> build/lib/xonsh/webconfig/js
copying xonsh/webconfig/js/LICENSE-bootstrap -> build/lib/xonsh/webconfig/js
running build_scripts
creating build/scripts-3.8
copying scripts/xon.sh -> build/scripts-3.8
installing to build/bdist.linux-x86_64/wheel
running install
Removed xonsh/parser_table.py
Removed xonsh/__amalgam__.py
Removed xonsh/completers/__amalgam__.py
Removed xonsh/history/__amalgam__.py
Removed xonsh/prompt/__amalgam__.py
Building lexer and parser tables.
Generating LALR tables
WARNING: 779 shift/reduce conflicts
WARNING: 138 reduce/reduce conflicts
WARNING: reduce/reduce conflict in state 20 resolved using rule (test_or_star_expr -> test)
WARNING: rejected rule (testlist -> test) in state 20
WARNING: reduce/reduce conflict in state 351 resolved using rule (test_or_star_expr -> test)
WARNING: rejected rule (testlist -> test) in state 351
WARNING: reduce/reduce conflict in state 376 resolved using rule (string_literal -> string_tok)
WARNING: rejected rule (subproc_arg_part -> string_tok) in state 376
WARNING: reduce/reduce conflict in state 1021 resolved using rule (subproc_atom -> at_lparen_tok testlist_comp RPAREN)
WARNING: rejected rule (subproc_arg_part -> at_lparen_tok testlist_comp RPAREN) in state 1021
WARNING: reduce/reduce conflict in state 1022 resolved using rule (subproc_atom -> atdollar_lparen_tok subproc RPAREN)
WARNING: rejected rule (subproc_arg_part -> atdollar_lparen_tok subproc RPAREN) in state 1022
WARNING: reduce/reduce conflict in state 1216 resolved using rule (subproc_atom -> atdollar_lparen_tok subproc bang_tok RPAREN)
WARNING: rejected rule (subproc_arg_part -> atdollar_lparen_tok subproc bang_tok RPAREN) in state 1216
WARNING: reduce/reduce conflict in state 1272 resolved using rule (subproc_atom -> atdollar_lparen_tok subproc bang_tok nocloser rparen_tok)
WARNING: rejected rule (subproc_arg_part -> atdollar_lparen_tok subproc bang_tok nocloser rparen_tok) in state 1272
WARNING: reduce/reduce conflict in state 1413 resolved using rule (nodedent -> INDENT any_dedent_toks DEDENT)
WARNING: rejected rule (any_dedent_tok -> DEDENT) in state 1413
Amalgamating xonsh
  excluding {'fs',
 'jupyter_kernel',
 'jupyter_shell',
 'macutils',
 'parser_table',
 'parser_test_table',
 'pyghooks',
 'pygments_cache',
 'pytest_plugin',
 'winutils',
 'wizard'}
  collapsed 40 modules
Amalgamating xonsh.completers
  excluding None
  collapsed 14 modules
Amalgamating xonsh.history
  excluding None
  collapsed 5 modules
Amalgamating xonsh.prompt
  excluding None
  collapsed 7 modules
fatal: not a git repository (or any of the parent directories): .git
failed to find git tags
Could not install Jupyter kernel spec, please install Jupyter/IPython.
running install_lib
creating build/bdist.linux-x86_64
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/xonsh
creating build/bdist.linux-x86_64/wheel/xonsh/completers
copying build/lib/xonsh/completers/pip.py -> build/bdist.linux-x86_64/wheel/xonsh/completers
copying build/lib/xonsh/completers/_aliases.py -> build/bdist.linux-x86_64/wheel/xonsh/completers
copying build/lib/xonsh/completers/dirs.py -> build/bdist.linux-x86_64/wheel/xonsh/completers
copying build/lib/xonsh/completers/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/completers
copying build/lib/xonsh/completers/xompletions.py -> build/bdist.linux-x86_64/wheel/xonsh/completers
copying build/lib/xonsh/completers/completer.py -> build/bdist.linux-x86_64/wheel/xonsh/completers
copying build/lib/xonsh/completers/bash_completion.py -> build/bdist.linux-x86_64/wheel/xonsh/completers
copying build/lib/xonsh/completers/tools.py -> build/bdist.linux-x86_64/wheel/xonsh/completers
copying build/lib/xonsh/completers/commands.py -> build/bdist.linux-x86_64/wheel/xonsh/completers
copying build/lib/xonsh/completers/path.py -> build/bdist.linux-x86_64/wheel/xonsh/completers
copying build/lib/xonsh/completers/init.py -> build/bdist.linux-x86_64/wheel/xonsh/completers
copying build/lib/xonsh/completers/base.py -> build/bdist.linux-x86_64/wheel/xonsh/completers
copying build/lib/xonsh/completers/__amalgam__.py -> build/bdist.linux-x86_64/wheel/xonsh/completers
copying build/lib/xonsh/completers/man.py -> build/bdist.linux-x86_64/wheel/xonsh/completers
copying build/lib/xonsh/completers/python.py -> build/bdist.linux-x86_64/wheel/xonsh/completers
copying build/lib/xonsh/completers/bash.py -> build/bdist.linux-x86_64/wheel/xonsh/completers
copying build/lib/xonsh/style_tools.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/lazyasd.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/wizard.py -> build/bdist.linux-x86_64/wheel/xonsh
creating build/bdist.linux-x86_64/wheel/xonsh/ptk_shell
copying build/lib/xonsh/ptk_shell/shell.py -> build/bdist.linux-x86_64/wheel/xonsh/ptk_shell
copying build/lib/xonsh/ptk_shell/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/ptk_shell
copying build/lib/xonsh/ptk_shell/completer.py -> build/bdist.linux-x86_64/wheel/xonsh/ptk_shell
copying build/lib/xonsh/ptk_shell/history.py -> build/bdist.linux-x86_64/wheel/xonsh/ptk_shell
copying build/lib/xonsh/ptk_shell/key_bindings.py -> build/bdist.linux-x86_64/wheel/xonsh/ptk_shell
copying build/lib/xonsh/imphooks.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/lazyimps.py -> build/bdist.linux-x86_64/wheel/xonsh
creating build/bdist.linux-x86_64/wheel/xonsh/lib
copying build/lib/xonsh/lib/collections.py -> build/bdist.linux-x86_64/wheel/xonsh/lib
copying build/lib/xonsh/lib/os.xsh -> build/bdist.linux-x86_64/wheel/xonsh/lib
copying build/lib/xonsh/lib/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/lib
copying build/lib/xonsh/lib/subprocess.xsh -> build/bdist.linux-x86_64/wheel/xonsh/lib
copying build/lib/xonsh/lib/itertools.py -> build/bdist.linux-x86_64/wheel/xonsh/lib
copying build/lib/xonsh/parser.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/jupyter_kernel.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/xontribs.json -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/shell.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/base_shell.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/fs.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/events.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/ansi_colors.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/lazyjson.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/lexer.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/openpy.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/codecache.py -> build/bdist.linux-x86_64/wheel/xonsh
creating build/bdist.linux-x86_64/wheel/xonsh/ply
creating build/bdist.linux-x86_64/wheel/xonsh/ply/ply
copying build/lib/xonsh/ply/ply/ygen.py -> build/bdist.linux-x86_64/wheel/xonsh/ply/ply
copying build/lib/xonsh/ply/ply/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/ply/ply
copying build/lib/xonsh/ply/ply/cpp.py -> build/bdist.linux-x86_64/wheel/xonsh/ply/ply
copying build/lib/xonsh/ply/ply/lex.py -> build/bdist.linux-x86_64/wheel/xonsh/ply/ply
copying build/lib/xonsh/ply/ply/ctokens.py -> build/bdist.linux-x86_64/wheel/xonsh/ply/ply
copying build/lib/xonsh/ply/ply/yacc.py -> build/bdist.linux-x86_64/wheel/xonsh/ply/ply
copying build/lib/xonsh/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/xonfig.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/dumb_shell.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/completer.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/winutils.py -> build/bdist.linux-x86_64/wheel/xonsh
creating build/bdist.linux-x86_64/wheel/xonsh/xoreutils
copying build/lib/xonsh/xoreutils/yes.py -> build/bdist.linux-x86_64/wheel/xonsh/xoreutils
copying build/lib/xonsh/xoreutils/cat.py -> build/bdist.linux-x86_64/wheel/xonsh/xoreutils
copying build/lib/xonsh/xoreutils/uptime.py -> build/bdist.linux-x86_64/wheel/xonsh/xoreutils
copying build/lib/xonsh/xoreutils/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/xoreutils
copying build/lib/xonsh/xoreutils/echo.py -> build/bdist.linux-x86_64/wheel/xonsh/xoreutils
copying build/lib/xonsh/xoreutils/which.py -> build/bdist.linux-x86_64/wheel/xonsh/xoreutils
copying build/lib/xonsh/xoreutils/pwd.py -> build/bdist.linux-x86_64/wheel/xonsh/xoreutils
copying build/lib/xonsh/xoreutils/_which.py -> build/bdist.linux-x86_64/wheel/xonsh/xoreutils
copying build/lib/xonsh/xoreutils/tee.py -> build/bdist.linux-x86_64/wheel/xonsh/xoreutils
copying build/lib/xonsh/xoreutils/util.py -> build/bdist.linux-x86_64/wheel/xonsh/xoreutils
copying build/lib/xonsh/xoreutils/tty.py -> build/bdist.linux-x86_64/wheel/xonsh/xoreutils
copying build/lib/xonsh/xoreutils/ulimit.py -> build/bdist.linux-x86_64/wheel/xonsh/xoreutils
copying build/lib/xonsh/xoreutils/umask.py -> build/bdist.linux-x86_64/wheel/xonsh/xoreutils
copying build/lib/xonsh/xontribs.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/dirstack.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/tools.py -> build/bdist.linux-x86_64/wheel/xonsh
creating build/bdist.linux-x86_64/wheel/xonsh/prompt
copying build/lib/xonsh/prompt/times.py -> build/bdist.linux-x86_64/wheel/xonsh/prompt
copying build/lib/xonsh/prompt/gitstatus.py -> build/bdist.linux-x86_64/wheel/xonsh/prompt
copying build/lib/xonsh/prompt/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/prompt
copying build/lib/xonsh/prompt/vc.py -> build/bdist.linux-x86_64/wheel/xonsh/prompt
copying build/lib/xonsh/prompt/cwd.py -> build/bdist.linux-x86_64/wheel/xonsh/prompt
copying build/lib/xonsh/prompt/base.py -> build/bdist.linux-x86_64/wheel/xonsh/prompt
copying build/lib/xonsh/prompt/__amalgam__.py -> build/bdist.linux-x86_64/wheel/xonsh/prompt
copying build/lib/xonsh/prompt/job.py -> build/bdist.linux-x86_64/wheel/xonsh/prompt
copying build/lib/xonsh/prompt/env.py -> build/bdist.linux-x86_64/wheel/xonsh/prompt
copying build/lib/xonsh/built_ins.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/aliases.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/pygments_cache.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/jobs.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/environ.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/main.py -> build/bdist.linux-x86_64/wheel/xonsh
creating build/bdist.linux-x86_64/wheel/xonsh/parsers
copying build/lib/xonsh/parsers/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/parsers
copying build/lib/xonsh/parsers/v38.py -> build/bdist.linux-x86_64/wheel/xonsh/parsers
copying build/lib/xonsh/parsers/fstring_adaptor.py -> build/bdist.linux-x86_64/wheel/xonsh/parsers
copying build/lib/xonsh/parsers/context_check.py -> build/bdist.linux-x86_64/wheel/xonsh/parsers
copying build/lib/xonsh/parsers/base.py -> build/bdist.linux-x86_64/wheel/xonsh/parsers
copying build/lib/xonsh/parsers/v36.py -> build/bdist.linux-x86_64/wheel/xonsh/parsers
copying build/lib/xonsh/ast.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/foreign_shells.py -> build/bdist.linux-x86_64/wheel/xonsh
creating build/bdist.linux-x86_64/wheel/xonsh/webconfig
copying build/lib/xonsh/webconfig/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/webconfig
copying build/lib/xonsh/webconfig/main.py -> build/bdist.linux-x86_64/wheel/xonsh/webconfig
copying build/lib/xonsh/webconfig/__main__.py -> build/bdist.linux-x86_64/wheel/xonsh/webconfig
copying build/lib/xonsh/webconfig/index.html -> build/bdist.linux-x86_64/wheel/xonsh/webconfig
creating build/bdist.linux-x86_64/wheel/xonsh/webconfig/js
copying build/lib/xonsh/webconfig/js/bootstrap.min.css -> build/bdist.linux-x86_64/wheel/xonsh/webconfig/js
copying build/lib/xonsh/webconfig/js/app.min.js -> build/bdist.linux-x86_64/wheel/xonsh/webconfig/js
copying build/lib/xonsh/webconfig/js/LICENSE-bootstrap -> build/bdist.linux-x86_64/wheel/xonsh/webconfig/js
copying build/lib/xonsh/timings.py -> build/bdist.linux-x86_64/wheel/xonsh
creating build/bdist.linux-x86_64/wheel/xonsh/ptk2
copying build/lib/xonsh/ptk2/shell.py -> build/bdist.linux-x86_64/wheel/xonsh/ptk2
copying build/lib/xonsh/ptk2/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/ptk2
copying build/lib/xonsh/ptk2/completer.py -> build/bdist.linux-x86_64/wheel/xonsh/ptk2
copying build/lib/xonsh/ptk2/history.py -> build/bdist.linux-x86_64/wheel/xonsh/ptk2
copying build/lib/xonsh/ptk2/key_bindings.py -> build/bdist.linux-x86_64/wheel/xonsh/ptk2
copying build/lib/xonsh/__main__.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/jupyter_shell.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/readline_shell.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/__amalgam__.py -> build/bdist.linux-x86_64/wheel/xonsh
creating build/bdist.linux-x86_64/wheel/xonsh/history
copying build/lib/xonsh/history/dummy.py -> build/bdist.linux-x86_64/wheel/xonsh/history
copying build/lib/xonsh/history/json.py -> build/bdist.linux-x86_64/wheel/xonsh/history
copying build/lib/xonsh/history/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/history
copying build/lib/xonsh/history/sqlite.py -> build/bdist.linux-x86_64/wheel/xonsh/history
copying build/lib/xonsh/history/main.py -> build/bdist.linux-x86_64/wheel/xonsh/history
copying build/lib/xonsh/history/base.py -> build/bdist.linux-x86_64/wheel/xonsh/history
copying build/lib/xonsh/history/__amalgam__.py -> build/bdist.linux-x86_64/wheel/xonsh/history
copying build/lib/xonsh/contexts.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/commands_cache.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/inspectors.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/tokenize.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/diff_history.py -> build/bdist.linux-x86_64/wheel/xonsh
creating build/bdist.linux-x86_64/wheel/xonsh/vended_ptk
creating build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/wcwidth
copying build/lib/xonsh/vended_ptk/wcwidth/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/wcwidth
copying build/lib/xonsh/vended_ptk/wcwidth/table_wide.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/wcwidth
copying build/lib/xonsh/vended_ptk/wcwidth/wcwidth.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/wcwidth
copying build/lib/xonsh/vended_ptk/wcwidth/table_zero.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/wcwidth
copying build/lib/xonsh/vended_ptk/wcwidth/unicode_versions.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/wcwidth
creating build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit
copying build/lib/xonsh/vended_ptk/prompt_toolkit/data_structures.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit
creating build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/eventloop
copying build/lib/xonsh/vended_ptk/prompt_toolkit/eventloop/dummy_contextvars.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/eventloop
copying build/lib/xonsh/vended_ptk/prompt_toolkit/eventloop/async_context_manager.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/eventloop
copying build/lib/xonsh/vended_ptk/prompt_toolkit/eventloop/utils.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/eventloop
copying build/lib/xonsh/vended_ptk/prompt_toolkit/eventloop/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/eventloop
copying build/lib/xonsh/vended_ptk/prompt_toolkit/eventloop/inputhook.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/eventloop
copying build/lib/xonsh/vended_ptk/prompt_toolkit/eventloop/win32.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/eventloop
copying build/lib/xonsh/vended_ptk/prompt_toolkit/eventloop/async_generator.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/eventloop
copying build/lib/xonsh/vended_ptk/prompt_toolkit/cache.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit
creating build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/widgets
copying build/lib/xonsh/vended_ptk/prompt_toolkit/widgets/toolbars.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/widgets
copying build/lib/xonsh/vended_ptk/prompt_toolkit/widgets/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/widgets
copying build/lib/xonsh/vended_ptk/prompt_toolkit/widgets/base.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/widgets
copying build/lib/xonsh/vended_ptk/prompt_toolkit/widgets/dialogs.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/widgets
copying build/lib/xonsh/vended_ptk/prompt_toolkit/widgets/menus.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/widgets
copying build/lib/xonsh/vended_ptk/prompt_toolkit/mouse_events.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit
copying build/lib/xonsh/vended_ptk/prompt_toolkit/buffer.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit
creating build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/input
copying build/lib/xonsh/vended_ptk/prompt_toolkit/input/ansi_escape_sequences.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/input
copying build/lib/xonsh/vended_ptk/prompt_toolkit/input/win32_pipe.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/input
copying build/lib/xonsh/vended_ptk/prompt_toolkit/input/posix_pipe.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/input
copying build/lib/xonsh/vended_ptk/prompt_toolkit/input/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/input
copying build/lib/xonsh/vended_ptk/prompt_toolkit/input/vt100.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/input
copying build/lib/xonsh/vended_ptk/prompt_toolkit/input/defaults.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/input
copying build/lib/xonsh/vended_ptk/prompt_toolkit/input/base.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/input
copying build/lib/xonsh/vended_ptk/prompt_toolkit/input/typeahead.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/input
copying build/lib/xonsh/vended_ptk/prompt_toolkit/input/win32.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/input
copying build/lib/xonsh/vended_ptk/prompt_toolkit/input/posix_utils.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/input
copying build/lib/xonsh/vended_ptk/prompt_toolkit/input/vt100_parser.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/input
copying build/lib/xonsh/vended_ptk/prompt_toolkit/token.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit
creating build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/clipboard
copying build/lib/xonsh/vended_ptk/prompt_toolkit/clipboard/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/clipboard
copying build/lib/xonsh/vended_ptk/prompt_toolkit/clipboard/in_memory.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/clipboard
copying build/lib/xonsh/vended_ptk/prompt_toolkit/clipboard/base.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/clipboard
copying build/lib/xonsh/vended_ptk/prompt_toolkit/clipboard/pyperclip.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/clipboard
copying build/lib/xonsh/vended_ptk/prompt_toolkit/renderer.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit
copying build/lib/xonsh/vended_ptk/prompt_toolkit/utils.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit
copying build/lib/xonsh/vended_ptk/prompt_toolkit/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit
creating build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/contrib
creating build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/contrib/completers
copying build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/completers/system.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/contrib/completers
copying build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/completers/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/contrib/completers
creating build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages
copying build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages/lexer.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages
copying build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages
copying build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages/validation.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages
copying build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages/compiler.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages
copying build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages/completion.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages
copying build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages/regex_parser.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages
creating build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/contrib/telnet
copying build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/telnet/protocol.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/contrib/telnet
copying build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/telnet/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/contrib/telnet
copying build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/telnet/log.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/contrib/telnet
copying build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/telnet/server.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/contrib/telnet
creating build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/contrib/ssh
copying build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/ssh/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/contrib/ssh
copying build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/ssh/server.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/contrib/ssh
copying build/lib/xonsh/vended_ptk/prompt_toolkit/contrib/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/contrib
copying build/lib/xonsh/vended_ptk/prompt_toolkit/log.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit
copying build/lib/xonsh/vended_ptk/prompt_toolkit/patch_stdout.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit
creating build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/application
copying build/lib/xonsh/vended_ptk/prompt_toolkit/application/dummy.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/application
copying build/lib/xonsh/vended_ptk/prompt_toolkit/application/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/application
copying build/lib/xonsh/vended_ptk/prompt_toolkit/application/application.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/application
copying build/lib/xonsh/vended_ptk/prompt_toolkit/application/run_in_terminal.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/application
copying build/lib/xonsh/vended_ptk/prompt_toolkit/application/current.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/application
copying build/lib/xonsh/vended_ptk/prompt_toolkit/validation.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit
copying build/lib/xonsh/vended_ptk/prompt_toolkit/history.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit
copying build/lib/xonsh/vended_ptk/prompt_toolkit/document.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit
copying build/lib/xonsh/vended_ptk/prompt_toolkit/auto_suggest.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit
copying build/lib/xonsh/vended_ptk/prompt_toolkit/enums.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit
creating build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/styles
copying build/lib/xonsh/vended_ptk/prompt_toolkit/styles/named_colors.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/styles
copying build/lib/xonsh/vended_ptk/prompt_toolkit/styles/style.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/styles
copying build/lib/xonsh/vended_ptk/prompt_toolkit/styles/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/styles
copying build/lib/xonsh/vended_ptk/prompt_toolkit/styles/pygments.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/styles
copying build/lib/xonsh/vended_ptk/prompt_toolkit/styles/defaults.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/styles
copying build/lib/xonsh/vended_ptk/prompt_toolkit/styles/base.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/styles
copying build/lib/xonsh/vended_ptk/prompt_toolkit/styles/style_transformation.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/styles
creating build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/completion
copying build/lib/xonsh/vended_ptk/prompt_toolkit/completion/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/completion
copying build/lib/xonsh/vended_ptk/prompt_toolkit/completion/fuzzy_completer.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/completion
copying build/lib/xonsh/vended_ptk/prompt_toolkit/completion/filesystem.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/completion
copying build/lib/xonsh/vended_ptk/prompt_toolkit/completion/word_completer.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/completion
copying build/lib/xonsh/vended_ptk/prompt_toolkit/completion/base.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/completion
copying build/lib/xonsh/vended_ptk/prompt_toolkit/completion/nested.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/completion
creating build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/output
copying build/lib/xonsh/vended_ptk/prompt_toolkit/output/conemu.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/output
copying build/lib/xonsh/vended_ptk/prompt_toolkit/output/windows10.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/output
copying build/lib/xonsh/vended_ptk/prompt_toolkit/output/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/output
copying build/lib/xonsh/vended_ptk/prompt_toolkit/output/color_depth.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/output
copying build/lib/xonsh/vended_ptk/prompt_toolkit/output/vt100.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/output
copying build/lib/xonsh/vended_ptk/prompt_toolkit/output/defaults.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/output
copying build/lib/xonsh/vended_ptk/prompt_toolkit/output/base.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/output
copying build/lib/xonsh/vended_ptk/prompt_toolkit/output/win32.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/output
copying build/lib/xonsh/vended_ptk/prompt_toolkit/selection.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit
creating build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/key_binding
copying build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/key_processor.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/key_binding
copying build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/key_binding
creating build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
copying build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/focus.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
copying build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/vi.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
copying build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/scroll.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
copying build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
copying build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/auto_suggest.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
copying build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/open_in_editor.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
copying build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/basic.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
copying build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/emacs.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
copying build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/search.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
copying build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/mouse.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
copying build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/named_commands.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
copying build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/cpr.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
copying build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/completion.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
copying build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/page_navigation.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/key_binding/bindings
copying build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/defaults.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/key_binding
copying build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/vi_state.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/key_binding
copying build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/digraphs.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/key_binding
copying build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/key_bindings.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/key_binding
copying build/lib/xonsh/vended_ptk/prompt_toolkit/key_binding/emacs_state.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/key_binding
creating build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/formatted_text
copying build/lib/xonsh/vended_ptk/prompt_toolkit/formatted_text/utils.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/formatted_text
copying build/lib/xonsh/vended_ptk/prompt_toolkit/formatted_text/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/formatted_text
copying build/lib/xonsh/vended_ptk/prompt_toolkit/formatted_text/html.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/formatted_text
copying build/lib/xonsh/vended_ptk/prompt_toolkit/formatted_text/pygments.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/formatted_text
copying build/lib/xonsh/vended_ptk/prompt_toolkit/formatted_text/base.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/formatted_text
copying build/lib/xonsh/vended_ptk/prompt_toolkit/formatted_text/ansi.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/formatted_text
creating build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/lexers
copying build/lib/xonsh/vended_ptk/prompt_toolkit/lexers/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/lexers
copying build/lib/xonsh/vended_ptk/prompt_toolkit/lexers/pygments.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/lexers
copying build/lib/xonsh/vended_ptk/prompt_toolkit/lexers/base.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/lexers
copying build/lib/xonsh/vended_ptk/prompt_toolkit/search.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit
creating build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/layout
copying build/lib/xonsh/vended_ptk/prompt_toolkit/layout/screen.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/layout
copying build/lib/xonsh/vended_ptk/prompt_toolkit/layout/dummy.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/layout
copying build/lib/xonsh/vended_ptk/prompt_toolkit/layout/processors.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/layout
copying build/lib/xonsh/vended_ptk/prompt_toolkit/layout/utils.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/layout
copying build/lib/xonsh/vended_ptk/prompt_toolkit/layout/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/layout
copying build/lib/xonsh/vended_ptk/prompt_toolkit/layout/margins.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/layout
copying build/lib/xonsh/vended_ptk/prompt_toolkit/layout/controls.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/layout
copying build/lib/xonsh/vended_ptk/prompt_toolkit/layout/mouse_handlers.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/layout
copying build/lib/xonsh/vended_ptk/prompt_toolkit/layout/dimension.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/layout
copying build/lib/xonsh/vended_ptk/prompt_toolkit/layout/layout.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/layout
copying build/lib/xonsh/vended_ptk/prompt_toolkit/layout/containers.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/layout
copying build/lib/xonsh/vended_ptk/prompt_toolkit/layout/menus.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/layout
copying build/lib/xonsh/vended_ptk/prompt_toolkit/win32_types.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit
copying build/lib/xonsh/vended_ptk/prompt_toolkit/keys.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit
creating build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/shortcuts
copying build/lib/xonsh/vended_ptk/prompt_toolkit/shortcuts/utils.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/shortcuts
copying build/lib/xonsh/vended_ptk/prompt_toolkit/shortcuts/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/shortcuts
copying build/lib/xonsh/vended_ptk/prompt_toolkit/shortcuts/prompt.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/shortcuts
copying build/lib/xonsh/vended_ptk/prompt_toolkit/shortcuts/dialogs.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/shortcuts
creating build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/shortcuts/progress_bar
copying build/lib/xonsh/vended_ptk/prompt_toolkit/shortcuts/progress_bar/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/shortcuts/progress_bar
copying build/lib/xonsh/vended_ptk/prompt_toolkit/shortcuts/progress_bar/base.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/shortcuts/progress_bar
copying build/lib/xonsh/vended_ptk/prompt_toolkit/shortcuts/progress_bar/formatters.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/shortcuts/progress_bar
creating build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/filters
copying build/lib/xonsh/vended_ptk/prompt_toolkit/filters/utils.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/filters
copying build/lib/xonsh/vended_ptk/prompt_toolkit/filters/__init__.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/filters
copying build/lib/xonsh/vended_ptk/prompt_toolkit/filters/app.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/filters
copying build/lib/xonsh/vended_ptk/prompt_toolkit/filters/base.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/filters
copying build/lib/xonsh/vended_ptk/prompt_toolkit/filters/cli.py -> build/bdist.linux-x86_64/wheel/xonsh/vended_ptk/prompt_toolkit/filters
copying build/lib/xonsh/pretty.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/tracer.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/parser_table.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/platform.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/execer.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/jsonutils.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/color_tools.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/pytest_plugin.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/macutils.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/proc.py -> build/bdist.linux-x86_64/wheel/xonsh
copying build/lib/xonsh/pyghooks.py -> build/bdist.linux-x86_64/wheel/xonsh
creating build/bdist.linux-x86_64/wheel/xontrib
copying build/lib/xontrib/jedi.xsh -> build/bdist.linux-x86_64/wheel/xontrib
copying build/lib/xontrib/bashisms.py -> build/bdist.linux-x86_64/wheel/xontrib
copying build/lib/xontrib/autovox.py -> build/bdist.linux-x86_64/wheel/xontrib
copying build/lib/xontrib/whole_word_jumping.py -> build/bdist.linux-x86_64/wheel/xontrib
copying build/lib/xontrib/distributed.py -> build/bdist.linux-x86_64/wheel/xontrib
copying build/lib/xontrib/mplhooks.py -> build/bdist.linux-x86_64/wheel/xontrib
copying build/lib/xontrib/free_cwd.py -> build/bdist.linux-x86_64/wheel/xontrib
copying build/lib/xontrib/pdb.py -> build/bdist.linux-x86_64/wheel/xontrib
copying build/lib/xontrib/coreutils.py -> build/bdist.linux-x86_64/wheel/xontrib
copying build/lib/xontrib/prompt_ret_code.xsh -> build/bdist.linux-x86_64/wheel/xontrib
copying build/lib/xontrib/abbrevs.py -> build/bdist.linux-x86_64/wheel/xontrib
copying build/lib/xontrib/mpl.py -> build/bdist.linux-x86_64/wheel/xontrib
copying build/lib/xontrib/vox.py -> build/bdist.linux-x86_64/wheel/xontrib
copying build/lib/xontrib/voxapi.py -> build/bdist.linux-x86_64/wheel/xontrib
running install_egg_info
running egg_info
creating xonsh.egg-info
writing xonsh.egg-info/PKG-INFO
writing dependency_links to xonsh.egg-info/dependency_links.txt
writing entry points to xonsh.egg-info/entry_points.txt
writing requirements to xonsh.egg-info/requires.txt
writing top-level names to xonsh.egg-info/top_level.txt
writing manifest file 'xonsh.egg-info/SOURCES.txt'
reading manifest file 'xonsh.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: no previously-included files matching '*.pyc' found anywhere in distribution
writing manifest file 'xonsh.egg-info/SOURCES.txt'
Copying xonsh.egg-info to build/bdist.linux-x86_64/wheel/xonsh-0.9.20-py3.8.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/xonsh-0.9.20.data
creating build/bdist.linux-x86_64/wheel/xonsh-0.9.20.data/scripts
copying build/scripts-3.8/xon.sh -> build/bdist.linux-x86_64/wheel/xonsh-0.9.20.data/scripts
changing mode of build/bdist.linux-x86_64/wheel/xonsh-0.9.20.data/scripts/xon.sh to 755
adding license file "AUTHORS.rst" (matched pattern "AUTHORS*")
creating build/bdist.linux-x86_64/wheel/xonsh-0.9.20.dist-info/WHEEL
creating 'dist/xonsh-0.9.20-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'xonsh/__amalgam__.py'
adding 'xonsh/__init__.py'
adding 'xonsh/__main__.py'
adding 'xonsh/aliases.py'
adding 'xonsh/ansi_colors.py'
adding 'xonsh/ast.py'
adding 'xonsh/base_shell.py'
adding 'xonsh/built_ins.py'
adding 'xonsh/codecache.py'
adding 'xonsh/color_tools.py'
adding 'xonsh/commands_cache.py'
adding 'xonsh/completer.py'
adding 'xonsh/contexts.py'
adding 'xonsh/diff_history.py'
adding 'xonsh/dirstack.py'
adding 'xonsh/dumb_shell.py'
adding 'xonsh/environ.py'
adding 'xonsh/events.py'
adding 'xonsh/execer.py'
adding 'xonsh/foreign_shells.py'
adding 'xonsh/fs.py'
adding 'xonsh/imphooks.py'
adding 'xonsh/inspectors.py'
adding 'xonsh/jobs.py'
adding 'xonsh/jsonutils.py'
adding 'xonsh/jupyter_kernel.py'
adding 'xonsh/jupyter_shell.py'
adding 'xonsh/lazyasd.py'
adding 'xonsh/lazyimps.py'
adding 'xonsh/lazyjson.py'
adding 'xonsh/lexer.py'
adding 'xonsh/macutils.py'
adding 'xonsh/main.py'
adding 'xonsh/openpy.py'
adding 'xonsh/parser.py'
adding 'xonsh/parser_table.py'
adding 'xonsh/platform.py'
adding 'xonsh/pretty.py'
adding 'xonsh/proc.py'
adding 'xonsh/pyghooks.py'
adding 'xonsh/pygments_cache.py'
adding 'xonsh/pytest_plugin.py'
adding 'xonsh/readline_shell.py'
adding 'xonsh/shell.py'
adding 'xonsh/style_tools.py'
adding 'xonsh/timings.py'
adding 'xonsh/tokenize.py'
adding 'xonsh/tools.py'
adding 'xonsh/tracer.py'
adding 'xonsh/winutils.py'
adding 'xonsh/wizard.py'
adding 'xonsh/xonfig.py'
adding 'xonsh/xontribs.json'
adding 'xonsh/xontribs.py'
adding 'xonsh/completers/__amalgam__.py'
adding 'xonsh/completers/__init__.py'
adding 'xonsh/completers/_aliases.py'
adding 'xonsh/completers/base.py'
adding 'xonsh/completers/bash.py'
adding 'xonsh/completers/bash_completion.py'
adding 'xonsh/completers/commands.py'
adding 'xonsh/completers/completer.py'
adding 'xonsh/completers/dirs.py'
adding 'xonsh/completers/init.py'
adding 'xonsh/completers/man.py'
adding 'xonsh/completers/path.py'
adding 'xonsh/completers/pip.py'
adding 'xonsh/completers/python.py'
adding 'xonsh/completers/tools.py'
adding 'xonsh/completers/xompletions.py'
adding 'xonsh/history/__amalgam__.py'
adding 'xonsh/history/__init__.py'
adding 'xonsh/history/base.py'
adding 'xonsh/history/dummy.py'
adding 'xonsh/history/json.py'
adding 'xonsh/history/main.py'
adding 'xonsh/history/sqlite.py'
adding 'xonsh/lib/__init__.py'
adding 'xonsh/lib/collections.py'
adding 'xonsh/lib/itertools.py'
adding 'xonsh/lib/os.xsh'
adding 'xonsh/lib/subprocess.xsh'
adding 'xonsh/parsers/__init__.py'
adding 'xonsh/parsers/base.py'
adding 'xonsh/parsers/context_check.py'
adding 'xonsh/parsers/fstring_adaptor.py'
adding 'xonsh/parsers/v36.py'
adding 'xonsh/parsers/v38.py'
adding 'xonsh/ply/ply/__init__.py'
adding 'xonsh/ply/ply/cpp.py'
adding 'xonsh/ply/ply/ctokens.py'
adding 'xonsh/ply/ply/lex.py'
adding 'xonsh/ply/ply/yacc.py'
adding 'xonsh/ply/ply/ygen.py'
adding 'xonsh/prompt/__amalgam__.py'
adding 'xonsh/prompt/__init__.py'
adding 'xonsh/prompt/base.py'
adding 'xonsh/prompt/cwd.py'
adding 'xonsh/prompt/env.py'
adding 'xonsh/prompt/gitstatus.py'
adding 'xonsh/prompt/job.py'
adding 'xonsh/prompt/times.py'
adding 'xonsh/prompt/vc.py'
adding 'xonsh/ptk2/__init__.py'
adding 'xonsh/ptk2/completer.py'
adding 'xonsh/ptk2/history.py'
adding 'xonsh/ptk2/key_bindings.py'
adding 'xonsh/ptk2/shell.py'
adding 'xonsh/ptk_shell/__init__.py'
adding 'xonsh/ptk_shell/completer.py'
adding 'xonsh/ptk_shell/history.py'
adding 'xonsh/ptk_shell/key_bindings.py'
adding 'xonsh/ptk_shell/shell.py'
adding 'xonsh/vended_ptk/prompt_toolkit/__init__.py'
adding 'xonsh/vended_ptk/prompt_toolkit/auto_suggest.py'
adding 'xonsh/vended_ptk/prompt_toolkit/buffer.py'
adding 'xonsh/vended_ptk/prompt_toolkit/cache.py'
adding 'xonsh/vended_ptk/prompt_toolkit/data_structures.py'
adding 'xonsh/vended_ptk/prompt_toolkit/document.py'
adding 'xonsh/vended_ptk/prompt_toolkit/enums.py'
adding 'xonsh/vended_ptk/prompt_toolkit/history.py'
adding 'xonsh/vended_ptk/prompt_toolkit/keys.py'
adding 'xonsh/vended_ptk/prompt_toolkit/log.py'
adding 'xonsh/vended_ptk/prompt_toolkit/mouse_events.py'
adding 'xonsh/vended_ptk/prompt_toolkit/patch_stdout.py'
adding 'xonsh/vended_ptk/prompt_toolkit/renderer.py'
adding 'xonsh/vended_ptk/prompt_toolkit/search.py'
adding 'xonsh/vended_ptk/prompt_toolkit/selection.py'
adding 'xonsh/vended_ptk/prompt_toolkit/token.py'
adding 'xonsh/vended_ptk/prompt_toolkit/utils.py'
adding 'xonsh/vended_ptk/prompt_toolkit/validation.py'
adding 'xonsh/vended_ptk/prompt_toolkit/win32_types.py'
adding 'xonsh/vended_ptk/prompt_toolkit/application/__init__.py'
adding 'xonsh/vended_ptk/prompt_toolkit/application/application.py'
adding 'xonsh/vended_ptk/prompt_toolkit/application/current.py'
adding 'xonsh/vended_ptk/prompt_toolkit/application/dummy.py'
adding 'xonsh/vended_ptk/prompt_toolkit/application/run_in_terminal.py'
adding 'xonsh/vended_ptk/prompt_toolkit/clipboard/__init__.py'
adding 'xonsh/vended_ptk/prompt_toolkit/clipboard/base.py'
adding 'xonsh/vended_ptk/prompt_toolkit/clipboard/in_memory.py'
adding 'xonsh/vended_ptk/prompt_toolkit/clipboard/pyperclip.py'
adding 'xonsh/vended_ptk/prompt_toolkit/completion/__init__.py'
adding 'xonsh/vended_ptk/prompt_toolkit/completion/base.py'
adding 'xonsh/vended_ptk/prompt_toolkit/completion/filesystem.py'
adding 'xonsh/vended_ptk/prompt_toolkit/completion/fuzzy_completer.py'
adding 'xonsh/vended_ptk/prompt_toolkit/completion/nested.py'
adding 'xonsh/vended_ptk/prompt_toolkit/completion/word_completer.py'
adding 'xonsh/vended_ptk/prompt_toolkit/contrib/__init__.py'
adding 'xonsh/vended_ptk/prompt_toolkit/contrib/completers/__init__.py'
adding 'xonsh/vended_ptk/prompt_toolkit/contrib/completers/system.py'
adding 'xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages/__init__.py'
adding 'xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages/compiler.py'
adding 'xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages/completion.py'
adding 'xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages/lexer.py'
adding 'xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages/regex_parser.py'
adding 'xonsh/vended_ptk/prompt_toolkit/contrib/regular_languages/validation.py'
adding 'xonsh/vended_ptk/prompt_toolkit/contrib/ssh/__init__.py'
adding 'xonsh/vended_ptk/prompt_toolkit/contrib/ssh/server.py'
adding 'xonsh/vended_ptk/prompt_toolkit/contrib/telnet/__init__.py'
adding 'xonsh/vended_ptk/prompt_toolkit/contrib/telnet/log.py'
adding 'xonsh/vended_ptk/prompt_toolkit/contrib/telnet/protocol.py'
adding 'xonsh/vended_ptk/prompt_toolkit/contrib/telnet/server.py'
adding 'xonsh/vended_ptk/prompt_toolkit/eventloop/__init__.py'
adding 'xonsh/vended_ptk/prompt_toolkit/eventloop/async_context_manager.py'
adding 'xonsh/vended_ptk/prompt_toolkit/eventloop/async_generator.py'
adding 'xonsh/vended_ptk/prompt_toolkit/eventloop/dummy_contextvars.py'
adding 'xonsh/vended_ptk/prompt_toolkit/eventloop/inputhook.py'
adding 'xonsh/vended_ptk/prompt_toolkit/eventloop/utils.py'
adding 'xonsh/vended_ptk/prompt_toolkit/eventloop/win32.py'
adding 'xonsh/vended_ptk/prompt_toolkit/filters/__init__.py'
adding 'xonsh/vended_ptk/prompt_toolkit/filters/app.py'
adding 'xonsh/vended_ptk/prompt_toolkit/filters/base.py'
adding 'xonsh/vended_ptk/prompt_toolkit/filters/cli.py'
adding 'xonsh/vended_ptk/prompt_toolkit/filters/utils.py'
adding 'xonsh/vended_ptk/prompt_toolkit/formatted_text/__init__.py'
adding 'xonsh/vended_ptk/prompt_toolkit/formatted_text/ansi.py'
adding 'xonsh/vended_ptk/prompt_toolkit/formatted_text/base.py'
adding 'xonsh/vended_ptk/prompt_toolkit/formatted_text/html.py'
adding 'xonsh/vended_ptk/prompt_toolkit/formatted_text/pygments.py'
adding 'xonsh/vended_ptk/prompt_toolkit/formatted_text/utils.py'
adding 'xonsh/vended_ptk/prompt_toolkit/input/__init__.py'
adding 'xonsh/vended_ptk/prompt_toolkit/input/ansi_escape_sequences.py'
adding 'xonsh/vended_ptk/prompt_toolkit/input/base.py'
adding 'xonsh/vended_ptk/prompt_toolkit/input/defaults.py'
adding 'xonsh/vended_ptk/prompt_toolkit/input/posix_pipe.py'
adding 'xonsh/vended_ptk/prompt_toolkit/input/posix_utils.py'
adding 'xonsh/vended_ptk/prompt_toolkit/input/typeahead.py'
adding 'xonsh/vended_ptk/prompt_toolkit/input/vt100.py'
adding 'xonsh/vended_ptk/prompt_toolkit/input/vt100_parser.py'
adding 'xonsh/vended_ptk/prompt_toolkit/input/win32.py'
adding 'xonsh/vended_ptk/prompt_toolkit/input/win32_pipe.py'
adding 'xonsh/vended_ptk/prompt_toolkit/key_binding/__init__.py'
adding 'xonsh/vended_ptk/prompt_toolkit/key_binding/defaults.py'
adding 'xonsh/vended_ptk/prompt_toolkit/key_binding/digraphs.py'
adding 'xonsh/vended_ptk/prompt_toolkit/key_binding/emacs_state.py'
adding 'xonsh/vended_ptk/prompt_toolkit/key_binding/key_bindings.py'
adding 'xonsh/vended_ptk/prompt_toolkit/key_binding/key_processor.py'
adding 'xonsh/vended_ptk/prompt_toolkit/key_binding/vi_state.py'
adding 'xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/__init__.py'
adding 'xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/auto_suggest.py'
adding 'xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/basic.py'
adding 'xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/completion.py'
adding 'xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/cpr.py'
adding 'xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/emacs.py'
adding 'xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/focus.py'
adding 'xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/mouse.py'
adding 'xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/named_commands.py'
adding 'xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/open_in_editor.py'
adding 'xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/page_navigation.py'
adding 'xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/scroll.py'
adding 'xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/search.py'
adding 'xonsh/vended_ptk/prompt_toolkit/key_binding/bindings/vi.py'
adding 'xonsh/vended_ptk/prompt_toolkit/layout/__init__.py'
adding 'xonsh/vended_ptk/prompt_toolkit/layout/containers.py'
adding 'xonsh/vended_ptk/prompt_toolkit/layout/controls.py'
adding 'xonsh/vended_ptk/prompt_toolkit/layout/dimension.py'
adding 'xonsh/vended_ptk/prompt_toolkit/layout/dummy.py'
adding 'xonsh/vended_ptk/prompt_toolkit/layout/layout.py'
adding 'xonsh/vended_ptk/prompt_toolkit/layout/margins.py'
adding 'xonsh/vended_ptk/prompt_toolkit/layout/menus.py'
adding 'xonsh/vended_ptk/prompt_toolkit/layout/mouse_handlers.py'
adding 'xonsh/vended_ptk/prompt_toolkit/layout/processors.py'
adding 'xonsh/vended_ptk/prompt_toolkit/layout/screen.py'
adding 'xonsh/vended_ptk/prompt_toolkit/layout/utils.py'
adding 'xonsh/vended_ptk/prompt_toolkit/lexers/__init__.py'
adding 'xonsh/vended_ptk/prompt_toolkit/lexers/base.py'
adding 'xonsh/vended_ptk/prompt_toolkit/lexers/pygments.py'
adding 'xonsh/vended_ptk/prompt_toolkit/output/__init__.py'
adding 'xonsh/vended_ptk/prompt_toolkit/output/base.py'
adding 'xonsh/vended_ptk/prompt_toolkit/output/color_depth.py'
adding 'xonsh/vended_ptk/prompt_toolkit/output/conemu.py'
adding 'xonsh/vended_ptk/prompt_toolkit/output/defaults.py'
adding 'xonsh/vended_ptk/prompt_toolkit/output/vt100.py'
adding 'xonsh/vended_ptk/prompt_toolkit/output/win32.py'
adding 'xonsh/vended_ptk/prompt_toolkit/output/windows10.py'
adding 'xonsh/vended_ptk/prompt_toolkit/shortcuts/__init__.py'
adding 'xonsh/vended_ptk/prompt_toolkit/shortcuts/dialogs.py'
adding 'xonsh/vended_ptk/prompt_toolkit/shortcuts/prompt.py'
adding 'xonsh/vended_ptk/prompt_toolkit/shortcuts/utils.py'
adding 'xonsh/vended_ptk/prompt_toolkit/shortcuts/progress_bar/__init__.py'
adding 'xonsh/vended_ptk/prompt_toolkit/shortcuts/progress_bar/base.py'
adding 'xonsh/vended_ptk/prompt_toolkit/shortcuts/progress_bar/formatters.py'
adding 'xonsh/vended_ptk/prompt_toolkit/styles/__init__.py'
adding 'xonsh/vended_ptk/prompt_toolkit/styles/base.py'
adding 'xonsh/vended_ptk/prompt_toolkit/styles/defaults.py'
adding 'xonsh/vended_ptk/prompt_toolkit/styles/named_colors.py'
adding 'xonsh/vended_ptk/prompt_toolkit/styles/pygments.py'
adding 'xonsh/vended_ptk/prompt_toolkit/styles/style.py'
adding 'xonsh/vended_ptk/prompt_toolkit/styles/style_transformation.py'
adding 'xonsh/vended_ptk/prompt_toolkit/widgets/__init__.py'
adding 'xonsh/vended_ptk/prompt_toolkit/widgets/base.py'
adding 'xonsh/vended_ptk/prompt_toolkit/widgets/dialogs.py'
adding 'xonsh/vended_ptk/prompt_toolkit/widgets/menus.py'
adding 'xonsh/vended_ptk/prompt_toolkit/widgets/toolbars.py'
adding 'xonsh/vended_ptk/wcwidth/__init__.py'
adding 'xonsh/vended_ptk/wcwidth/table_wide.py'
adding 'xonsh/vended_ptk/wcwidth/table_zero.py'
adding 'xonsh/vended_ptk/wcwidth/unicode_versions.py'
adding 'xonsh/vended_ptk/wcwidth/wcwidth.py'
adding 'xonsh/webconfig/__init__.py'
adding 'xonsh/webconfig/__main__.py'
adding 'xonsh/webconfig/index.html'
adding 'xonsh/webconfig/main.py'
adding 'xonsh/webconfig/js/LICENSE-bootstrap'
adding 'xonsh/webconfig/js/app.min.js'
adding 'xonsh/webconfig/js/bootstrap.min.css'
adding 'xonsh/xoreutils/__init__.py'
adding 'xonsh/xoreutils/_which.py'
adding 'xonsh/xoreutils/cat.py'
adding 'xonsh/xoreutils/echo.py'
adding 'xonsh/xoreutils/pwd.py'
adding 'xonsh/xoreutils/tee.py'
adding 'xonsh/xoreutils/tty.py'
adding 'xonsh/xoreutils/ulimit.py'
adding 'xonsh/xoreutils/umask.py'
adding 'xonsh/xoreutils/uptime.py'
adding 'xonsh/xoreutils/util.py'
adding 'xonsh/xoreutils/which.py'
adding 'xonsh/xoreutils/yes.py'
adding 'xonsh-0.9.20.data/scripts/xon.sh'
adding 'xontrib/abbrevs.py'
adding 'xontrib/autovox.py'
adding 'xontrib/bashisms.py'
adding 'xontrib/coreutils.py'
adding 'xontrib/distributed.py'
adding 'xontrib/free_cwd.py'
adding 'xontrib/jedi.xsh'
adding 'xontrib/mpl.py'
adding 'xontrib/mplhooks.py'
adding 'xontrib/pdb.py'
adding 'xontrib/prompt_ret_code.xsh'
adding 'xontrib/vox.py'
adding 'xontrib/voxapi.py'
adding 'xontrib/whole_word_jumping.py'
adding 'xonsh-0.9.20.dist-info/AUTHORS.rst'
adding 'xonsh-0.9.20.dist-info/METADATA'
adding 'xonsh-0.9.20.dist-info/WHEEL'
adding 'xonsh-0.9.20.dist-info/entry_points.txt'
adding 'xonsh-0.9.20.dist-info/top_level.txt'
adding 'xonsh-0.9.20.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/source/dist /build/source
Processing ./xonsh-0.9.20-py3-none-any.whl
Installing collected packages: xonsh
  WARNING: The scripts xonsh and xonsh-cat are installed in '/nix/store/ghwc1hzg0z4118g9lxrc9hz234gi3rp2-xonsh-0.9.20/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed xonsh-0.9.20
/build/source
Finished executing pipInstallPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ghwc1hzg0z4118g9lxrc9hz234gi3rp2-xonsh-0.9.20
strip is /nix/store/gmi6xrkl95h6iypv00dvdpm3f4md9i6i-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ghwc1hzg0z4118g9lxrc9hz234gi3rp2-xonsh-0.9.20/lib  /nix/store/ghwc1hzg0z4118g9lxrc9hz234gi3rp2-xonsh-0.9.20/bin
patching script interpreter paths in /nix/store/ghwc1hzg0z4118g9lxrc9hz234gi3rp2-xonsh-0.9.20
checking for references to /build/ in /nix/store/ghwc1hzg0z4118g9lxrc9hz234gi3rp2-xonsh-0.9.20...
Rewriting #!/nix/store/3pprxyshd78a4y90hrj3y3wn8w8vinqb-python3-3.8.5/bin/python3.8 to #!/nix/store/3pprxyshd78a4y90hrj3y3wn8w8vinqb-python3-3.8.5
wrapping `/nix/store/ghwc1hzg0z4118g9lxrc9hz234gi3rp2-xonsh-0.9.20/bin/xonsh'...
Rewriting #!/nix/store/3pprxyshd78a4y90hrj3y3wn8w8vinqb-python3-3.8.5/bin/python3.8 to #!/nix/store/3pprxyshd78a4y90hrj3y3wn8w8vinqb-python3-3.8.5
wrapping `/nix/store/ghwc1hzg0z4118g9lxrc9hz234gi3rp2-xonsh-0.9.20/bin/xonsh-cat'...
Rewriting #!/nix/store/npfsrhkjww5q7sax7p7ijcrj3wlbrxn7-bash-4.4-p23/bin/sh to #!/nix/store/3pprxyshd78a4y90hrj3y3wn8w8vinqb-python3-3.8.5
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
running install tests
/nix/store/ix9f0xqx55nnlx28fsar799bwvqx2g3f-python3.8-pytest-5.4.3/lib/python3.8/site-packages/_pytest/compat.py:333: PytestDeprecationWarning: The TerminalReporter.writer attribute is deprecated, use TerminalReporter._tw instead at your own risk.
See https://docs.pytest.org/en/latest/deprecations.html#terminalreporter-writer for more information.
  return getattr(object, name, default)
============================= test session starts ==============================
platform linux -- Python 3.8.5, pytest-5.4.3, py-1.9.0, pluggy-0.13.1
rootdir: /build/source
plugins: xonsh-0.9.20, rerunfailures-9.0
collected 4164 items / 210 deselected / 1 skipped / 3953 selected              

tests/test_xonsh.xsh ...                                                 [  0%]
tests/test_lib/test_subprocess.xsh ....                                  [  0%]
tests/test_aliases.py .............                                      [  0%]
tests/test_ansi_colors.py .............................................. [  1%]
........................................................................ [  3%]
........................................................................ [  5%]
........................................................................ [  7%]
........................................................................ [  8%]
........................................................................ [ 10%]
........................................................................ [ 12%]
........................................................................ [ 14%]
........................................................................ [ 16%]
........................................................................ [ 18%]
......                                                                   [ 18%]
tests/test_ast.py ...........................                            [ 18%]
tests/test_base_shell.py ..                                              [ 18%]
tests/test_bashisms.py ......................                            [ 19%]
tests/test_color_tools.py ............................                   [ 20%]
tests/test_commands_cache.py .................................           [ 21%]
tests/test_contexts.py .........................                         [ 21%]
tests/test_dirstack.py ......                                            [ 21%]
tests/test_dirstack_unc.py ..ssssssss                                    [ 22%]
tests/test_environ.py .................s................................ [ 23%]
.......                                                                  [ 23%]
tests/test_events.py ..........                                          [ 23%]
tests/test_execer.py ss...........................                       [ 24%]
tests/test_foreign_shells.py .....s                                      [ 24%]
tests/test_history.py ..............................................     [ 25%]
tests/test_history_sqlite.py ...............                             [ 26%]
tests/test_imphooks.py .......                                           [ 26%]
tests/test_integrations.py sssssssssssssssssssssssssssssssssssssssssssss [ 27%]
                                                                         [ 27%]
tests/test_jsonutils.py .......                                          [ 27%]
tests/test_lazyasd.py .                                                  [ 27%]
tests/test_lazyjson.py ...................                               [ 28%]
tests/test_lexer.py .................................................... [ 29%]
...........................                                              [ 30%]
tests/test_news.py .                                                     [ 30%]
tests/test_parser.py ................................................... [ 31%]
........................................................................ [ 33%]
........................................................................ [ 35%]
........................................................................ [ 36%]
........................................................................ [ 38%]
........................................................................ [ 40%]
........................................................................ [ 42%]
........................................................................ [ 44%]
........................................................................ [ 46%]
........................................................................ [ 47%]
........................................................................ [ 49%]
........................................................................ [ 51%]
........................................................................ [ 53%]
........................................................................ [ 55%]
........................................................................ [ 57%]
........................................................................ [ 58%]
........................................................................ [ 60%]
........................................................................ [ 62%]
........................................................................ [ 64%]
........................................................................ [ 66%]
........................................................................ [ 67%]
........................................................................ [ 69%]
........................................................................ [ 71%]
........................................................................ [ 73%]
........................................................................ [ 75%]
........................................................................ [ 77%]
........................................................................ [ 78%]
........................................................................ [ 80%]
........................................................................ [ 82%]
...............................................                          [ 83%]
tests/test_path_completers.py ...                                        [ 83%]
tests/test_platform.py .                                                 [ 83%]
tests/test_prompt.py ...........................................ss...    [ 85%]
tests/test_ptk_completer.py .....                                        [ 85%]
tests/test_ptk_history.py ...                                            [ 85%]
tests/test_ptk_multiline.py .......                                      [ 85%]
tests/test_ptk_shell.py ..............                                   [ 85%]
tests/test_python_completers.py ...........                              [ 86%]
tests/test_readline_shell.py ..........                                  [ 86%]
tests/test_tools.py .................................................... [ 87%]
........................................................................ [ 89%]
........................................................................ [ 91%]
........................................................................ [ 93%]
........................................................................ [ 94%]
........................................................................ [ 96%]
......................................                                   [ 97%]
tests/test_vox.py .FFF...F                                               [ 97%]
tests/test_wizard.py ....                                                [ 97%]
tests/test_xontribs.py ....                                              [ 98%]
tests/test_xoreutils.py ..............                                   [ 98%]
tests/aliases/test_source.py ..                                          [ 98%]
tests/aliases/test_xexec.py .......                                      [ 98%]
tests/completers/test_pip_completer.py .....................             [ 99%]
tests/test_lib/test_collections.py ..............                        [ 99%]
tests/test_lib/test_itertools.py ...                                     [ 99%]
tests/xontribs/test_jedi.py ................                             [100%]

=================================== FAILURES ===================================
________________________________ test_activate _________________________________

xonsh_builtins = <module 'builtins' (built-in)>
tmpdir = local('/build/pytest-of-nixbld/pytest-0/test_activate0')

    @skip_if_on_msys
    @skip_if_on_conda
    def test_activate(xonsh_builtins, tmpdir):
        """
        Creates a virtual environment, gets it, enumerates it, and then deletes it.
        """
        xonsh_builtins.__xonsh__.env["VIRTUALENV_HOME"] = str(tmpdir)
        # I consider the case that the user doesn't have a PATH set to be unreasonable
        xonsh_builtins.__xonsh__.env.setdefault("PATH", [])

        last_event = None

        @xonsh_builtins.events.vox_on_activate
        def activate(name, **_):
            nonlocal last_event
            last_event = "activate", name

        @xonsh_builtins.events.vox_on_deactivate
        def deactivate(name, **_):
            nonlocal last_event
            last_event = "deactivate", name

        vox = Vox()
        vox.create("spam")
>       vox.activate("spam")

/build/source/tests/test_vox.py:76:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/build/source/xontrib/voxapi.py:361: in activate
    if env["VIRTUAL_ENV"]:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <tools.DummyEnv object at 0x7fffe9a5f970>, k = 'VIRTUAL_ENV'

    def __getitem__(self, k):
        if k is ...:
            return self
        else:
>           return self._d[k]
E           KeyError: 'VIRTUAL_ENV'

/build/source/tests/tools.py:123: KeyError
__________________________ test_activate_non_vox_venv __________________________

xonsh_builtins = <module 'builtins' (built-in)>
tmpdir = local('/build/pytest-of-nixbld/pytest-0/test_activate_non_vox_venv0')

    @skip_if_on_msys
    @skip_if_on_conda
    def test_activate_non_vox_venv(xonsh_builtins, tmpdir):
        """
        Create a virtual environment using Python's built-in venv module
        (not in VIRTUALENV_HOME) and verify that vox can activate it correctly.
        """
        xonsh_builtins.__xonsh__.env.setdefault("PATH", [])

        last_event = None

        @xonsh_builtins.events.vox_on_activate
        def activate(name, path, **_):
            nonlocal last_event
            last_event = "activate", name, path

        @xonsh_builtins.events.vox_on_deactivate
        def deactivate(name, path, **_):
            nonlocal last_event
            last_event = "deactivate", name, path

        with tmpdir.as_cwd():
            venv_dirname = "venv"
            sp.run([sys.executable, "-m", "venv", venv_dirname])
            vox = Vox()
>           vox.activate(venv_dirname)

/build/source/tests/test_vox.py:109:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/build/source/xontrib/voxapi.py:361: in activate
    if env["VIRTUAL_ENV"]:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <tools.DummyEnv object at 0x7fffe7fcb6d0>, k = 'VIRTUAL_ENV'

    def __getitem__(self, k):
        if k is ...:
            return self
        else:
>           return self._d[k]
E           KeyError: 'VIRTUAL_ENV'

/build/source/tests/tools.py:123: KeyError
__________________________________ test_path ___________________________________

xonsh_builtins = <module 'builtins' (built-in)>
tmpdir = local('/build/pytest-of-nixbld/pytest-0/test_path0')

    @skip_if_on_msys
    @skip_if_on_conda
    def test_path(xonsh_builtins, tmpdir):
        """
        Test to make sure Vox properly activates and deactivates by examining $PATH
        """
        xonsh_builtins.__xonsh__.env["VIRTUALENV_HOME"] = str(tmpdir)
        # I consider the case that the user doesn't have a PATH set to be unreasonable
        xonsh_builtins.__xonsh__.env.setdefault("PATH", [])

        oldpath = list(xonsh_builtins.__xonsh__.env["PATH"])
        vox = Vox()
        vox.create("eggs")

>       vox.activate("eggs")

/build/source/tests/test_vox.py:147:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/build/source/xontrib/voxapi.py:361: in activate
    if env["VIRTUAL_ENV"]:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <tools.DummyEnv object at 0x7fffe5827e80>, k = 'VIRTUAL_ENV'

    def __getitem__(self, k):
        if k is ...:
            return self
        else:
>           return self._d[k]
E           KeyError: 'VIRTUAL_ENV'

/build/source/tests/tools.py:123: KeyError
_________________________________ test_autovox _________________________________

xonsh_builtins = <module 'builtins' (built-in)>
tmpdir = local('/build/pytest-of-nixbld/pytest-0/test_autovox0')

    @skip_if_on_msys
    @skip_if_on_conda
    def test_autovox(xonsh_builtins, tmpdir):
        """
        Tests that autovox works
        """
        import importlib
        import xonsh.dirstack

        # Set up an isolated venv home
        xonsh_builtins.__xonsh__.env["VIRTUALENV_HOME"] = str(tmpdir)

        # Makes sure that event handlers are registered
        import xontrib.autovox

        importlib.reload(xontrib.autovox)

        # Set up enough environment for xonsh to function
        xonsh_builtins.__xonsh__.env["PWD"] = os.getcwd()
        xonsh_builtins.__xonsh__.env["DIRSTACK_SIZE"] = 10
        xonsh_builtins.__xonsh__.env["PATH"] = []

        xonsh_builtins.__xonsh__.env["XONSH_SHOW_TRACEBACK"] = True

        @xonsh_builtins.events.autovox_policy
        def policy(path, **_):
            print("Checking", repr(path), vox.active())
            if str(path) == str(tmpdir):
                return "myenv"

        vox = Vox()

        print(xonsh_builtins.__xonsh__.env["PWD"])
        xonsh.dirstack.pushd([str(tmpdir)])
        print(xonsh_builtins.__xonsh__.env["PWD"])
>       assert vox.active() is None

/build/source/tests/test_vox.py:267:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/build/source/xontrib/voxapi.py:339: in active
    if not env["VIRTUAL_ENV"]:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <tools.DummyEnv object at 0x7fffe726dcd0>, k = 'VIRTUAL_ENV'

    def __getitem__(self, k):
        if k is ...:
            return self
        else:
>           return self._d[k]
E           KeyError: 'VIRTUAL_ENV'

/build/source/tests/tools.py:123: KeyError
----------------------------- Captured stdout call -----------------------------
/build/tmpdlh3zg6i
/build/pytest-of-nixbld/pytest-0/test_autovox0
----------------------------- Captured stderr call -----------------------------
xonsh: For full traceback set: $XONSH_SHOW_TRACEBACK = True
xonsh: To log full traceback to a file set: $XONSH_TRACEBACK_LOGFILE = <filename>
Traceback (most recent call last):
  File "/nix/store/ghwc1hzg0z4118g9lxrc9hz234gi3rp2-xonsh-0.9.20/lib/python3.8/site-packages/xonsh/__amalgam__.py", line 9640, in fire
    rv = handler(**kwargs)
  File "/build/source/tests/test_vox.py", line 258, in policy
    print("Checking", repr(path), vox.active())
  File "/build/source/xontrib/voxapi.py", line 339, in active
    if not env["VIRTUAL_ENV"]:
  File "/build/source/tests/tools.py", line 123, in __getitem__
    return self._d[k]
KeyError: 'VIRTUAL_ENV'
Exception raised in event handler; ignored.
xonsh: For full traceback set: $XONSH_SHOW_TRACEBACK = True
xonsh: To log full traceback to a file set: $XONSH_TRACEBACK_LOGFILE = <filename>
Traceback (most recent call last):
  File "/nix/store/ghwc1hzg0z4118g9lxrc9hz234gi3rp2-xonsh-0.9.20/lib/python3.8/site-packages/xonsh/__amalgam__.py", line 9640, in fire
    rv = handler(**kwargs)
  File "/build/source/tests/test_vox.py", line 258, in policy
    print("Checking", repr(path), vox.active())
  File "/build/source/xontrib/voxapi.py", line 339, in active
    if not env["VIRTUAL_ENV"]:
  File "/build/source/tests/tools.py", line 123, in __getitem__
    return self._d[k]
KeyError: 'VIRTUAL_ENV'
Exception raised in event handler; ignored.
xonsh: For full traceback set: $XONSH_SHOW_TRACEBACK = True
xonsh: To log full traceback to a file set: $XONSH_TRACEBACK_LOGFILE = <filename>
Traceback (most recent call last):
  File "/nix/store/ghwc1hzg0z4118g9lxrc9hz234gi3rp2-xonsh-0.9.20/lib/python3.8/site-packages/xonsh/__amalgam__.py", line 9640, in fire
    rv = handler(**kwargs)
  File "/build/source/tests/test_vox.py", line 258, in policy
    print("Checking", repr(path), vox.active())
  File "/build/source/xontrib/voxapi.py", line 339, in active
    if not env["VIRTUAL_ENV"]:
  File "/build/source/tests/tools.py", line 123, in __getitem__
    return self._d[k]
KeyError: 'VIRTUAL_ENV'
Exception raised in event handler; ignored.
xonsh: For full traceback set: $XONSH_SHOW_TRACEBACK = True
xonsh: To log full traceback to a file set: $XONSH_TRACEBACK_LOGFILE = <filename>
Traceback (most recent call last):
  File "/nix/store/ghwc1hzg0z4118g9lxrc9hz234gi3rp2-xonsh-0.9.20/lib/python3.8/site-packages/xonsh/__amalgam__.py", line 9640, in fire
    rv = handler(**kwargs)
  File "/build/source/tests/test_vox.py", line 258, in policy
    print("Checking", repr(path), vox.active())
  File "/build/source/xontrib/voxapi.py", line 339, in active
    if not env["VIRTUAL_ENV"]:
  File "/build/source/tests/tools.py", line 123, in __getitem__
    return self._d[k]
KeyError: 'VIRTUAL_ENV'
Exception raised in event handler; ignored.
xonsh: For full traceback set: $XONSH_SHOW_TRACEBACK = True
xonsh: To log full traceback to a file set: $XONSH_TRACEBACK_LOGFILE = <filename>
Traceback (most recent call last):
  File "/nix/store/ghwc1hzg0z4118g9lxrc9hz234gi3rp2-xonsh-0.9.20/lib/python3.8/site-packages/xonsh/__amalgam__.py", line 9640, in fire
    rv = handler(**kwargs)
  File "/build/source/tests/test_vox.py", line 258, in policy
    print("Checking", repr(path), vox.active())
  File "/build/source/xontrib/voxapi.py", line 339, in active
    if not env["VIRTUAL_ENV"]:
  File "/build/source/tests/tools.py", line 123, in __getitem__
    return self._d[k]
KeyError: 'VIRTUAL_ENV'
Exception raised in event handler; ignored.
xonsh: For full traceback set: $XONSH_SHOW_TRACEBACK = True
xonsh: To log full traceback to a file set: $XONSH_TRACEBACK_LOGFILE = <filename>
Traceback (most recent call last):
  File "/nix/store/ghwc1hzg0z4118g9lxrc9hz234gi3rp2-xonsh-0.9.20/lib/python3.8/site-packages/xonsh/__amalgam__.py", line 9640, in fire
    rv = handler(**kwargs)
  File "/build/source/tests/test_vox.py", line 258, in policy
    print("Checking", repr(path), vox.active())
  File "/build/source/xontrib/voxapi.py", line 339, in active
    if not env["VIRTUAL_ENV"]:
  File "/build/source/tests/tools.py", line 123, in __getitem__
    return self._d[k]
KeyError: 'VIRTUAL_ENV'
Exception raised in event handler; ignored.
xonsh: For full traceback set: $XONSH_SHOW_TRACEBACK = True
xonsh: To log full traceback to a file set: $XONSH_TRACEBACK_LOGFILE = <filename>
Traceback (most recent call last):
  File "/nix/store/ghwc1hzg0z4118g9lxrc9hz234gi3rp2-xonsh-0.9.20/lib/python3.8/site-packages/xonsh/__amalgam__.py", line 9640, in fire
    rv = handler(**kwargs)
  File "/build/source/tests/test_vox.py", line 258, in policy
    print("Checking", repr(path), vox.active())
  File "/build/source/xontrib/voxapi.py", line 339, in active
    if not env["VIRTUAL_ENV"]:
  File "/build/source/tests/tools.py", line 123, in __getitem__
    return self._d[k]
KeyError: 'VIRTUAL_ENV'
Exception raised in event handler; ignored.
xonsh: For full traceback set: $XONSH_SHOW_TRACEBACK = True
xonsh: To log full traceback to a file set: $XONSH_TRACEBACK_LOGFILE = <filename>
Traceback (most recent call last):
  File "/nix/store/ghwc1hzg0z4118g9lxrc9hz234gi3rp2-xonsh-0.9.20/lib/python3.8/site-packages/xonsh/__amalgam__.py", line 9640, in fire
    rv = handler(**kwargs)
  File "/build/source/tests/test_vox.py", line 258, in policy
    print("Checking", repr(path), vox.active())
  File "/build/source/xontrib/voxapi.py", line 339, in active
    if not env["VIRTUAL_ENV"]:
  File "/build/source/tests/tools.py", line 123, in __getitem__
    return self._d[k]
KeyError: 'VIRTUAL_ENV'
Exception raised in event handler; ignored.
xonsh: For full traceback set: $XONSH_SHOW_TRACEBACK = True
xonsh: To log full traceback to a file set: $XONSH_TRACEBACK_LOGFILE = <filename>
Traceback (most recent call last):
  File "/nix/store/ghwc1hzg0z4118g9lxrc9hz234gi3rp2-xonsh-0.9.20/lib/python3.8/site-packages/xonsh/__amalgam__.py", line 9640, in fire
    rv = handler(**kwargs)
  File "/build/source/tests/test_vox.py", line 258, in policy
    print("Checking", repr(path), vox.active())
  File "/build/source/xontrib/voxapi.py", line 339, in active
    if not env["VIRTUAL_ENV"]:
  File "/build/source/tests/tools.py", line 123, in __getitem__
    return self._d[k]
KeyError: 'VIRTUAL_ENV'
Exception raised in event handler; ignored.
xonsh: For full traceback set: $XONSH_SHOW_TRACEBACK = True
xonsh: To log full traceback to a file set: $XONSH_TRACEBACK_LOGFILE = <filename>
Traceback (most recent call last):
  File "/nix/store/ghwc1hzg0z4118g9lxrc9hz234gi3rp2-xonsh-0.9.20/lib/python3.8/site-packages/xonsh/__amalgam__.py", line 9640, in fire
    rv = handler(**kwargs)
  File "/build/source/tests/test_vox.py", line 258, in policy
    print("Checking", repr(path), vox.active())
  File "/build/source/xontrib/voxapi.py", line 339, in active
    if not env["VIRTUAL_ENV"]:
  File "/build/source/tests/tools.py", line 123, in __getitem__
    return self._d[k]
KeyError: 'VIRTUAL_ENV'
Exception raised in event handler; ignored.
xonsh: For full traceback set: $XONSH_SHOW_TRACEBACK = True
xonsh: To log full traceback to a file set: $XONSH_TRACEBACK_LOGFILE = <filename>
Traceback (most recent call last):
  File "/nix/store/ghwc1hzg0z4118g9lxrc9hz234gi3rp2-xonsh-0.9.20/lib/python3.8/site-packages/xonsh/__amalgam__.py", line 9640, in fire
    rv = handler(**kwargs)
  File "/build/source/tests/test_vox.py", line 258, in policy
    print("Checking", repr(path), vox.active())
  File "/build/source/xontrib/voxapi.py", line 339, in active
    if not env["VIRTUAL_ENV"]:
  File "/build/source/tests/tools.py", line 123, in __getitem__
    return self._d[k]
KeyError: 'VIRTUAL_ENV'
Exception raised in event handler; ignored.
xonsh: For full traceback set: $XONSH_SHOW_TRACEBACK = True
xonsh: To log full traceback to a file set: $XONSH_TRACEBACK_LOGFILE = <filename>
Traceback (most recent call last):
  File "/nix/store/ghwc1hzg0z4118g9lxrc9hz234gi3rp2-xonsh-0.9.20/lib/python3.8/site-packages/xonsh/__amalgam__.py", line 9640, in fire
    rv = handler(**kwargs)
  File "/build/source/tests/test_vox.py", line 258, in policy
    print("Checking", repr(path), vox.active())
  File "/build/source/xontrib/voxapi.py", line 339, in active
    if not env["VIRTUAL_ENV"]:
  File "/build/source/tests/tools.py", line 123, in __getitem__
    return self._d[k]
KeyError: 'VIRTUAL_ENV'
Exception raised in event handler; ignored.
xonsh: For full traceback set: $XONSH_SHOW_TRACEBACK = True
xonsh: To log full traceback to a file set: $XONSH_TRACEBACK_LOGFILE = <filename>
Traceback (most recent call last):
  File "/nix/store/ghwc1hzg0z4118g9lxrc9hz234gi3rp2-xonsh-0.9.20/lib/python3.8/site-packages/xonsh/__amalgam__.py", line 9640, in fire
    rv = handler(**kwargs)
  File "/build/source/tests/test_vox.py", line 258, in policy
    print("Checking", repr(path), vox.active())
  File "/build/source/xontrib/voxapi.py", line 339, in active
    if not env["VIRTUAL_ENV"]:
  File "/build/source/tests/tools.py", line 123, in __getitem__
    return self._d[k]
KeyError: 'VIRTUAL_ENV'
Exception raised in event handler; ignored.
xonsh: For full traceback set: $XONSH_SHOW_TRACEBACK = True
xonsh: To log full traceback to a file set: $XONSH_TRACEBACK_LOGFILE = <filename>
Traceback (most recent call last):
  File "/nix/store/ghwc1hzg0z4118g9lxrc9hz234gi3rp2-xonsh-0.9.20/lib/python3.8/site-packages/xonsh/__amalgam__.py", line 9640, in fire
    rv = handler(**kwargs)
  File "/build/source/tests/test_vox.py", line 258, in policy
    print("Checking", repr(path), vox.active())
  File "/build/source/xontrib/voxapi.py", line 339, in active
    if not env["VIRTUAL_ENV"]:
  File "/build/source/tests/tools.py", line 123, in __getitem__
    return self._d[k]
KeyError: 'VIRTUAL_ENV'
Exception raised in event handler; ignored.
xonsh: For full traceback set: $XONSH_SHOW_TRACEBACK = True
xonsh: To log full traceback to a file set: $XONSH_TRACEBACK_LOGFILE = <filename>
Traceback (most recent call last):
  File "/nix/store/ghwc1hzg0z4118g9lxrc9hz234gi3rp2-xonsh-0.9.20/lib/python3.8/site-packages/xonsh/__amalgam__.py", line 9640, in fire
    rv = handler(**kwargs)
  File "/build/source/tests/test_vox.py", line 258, in policy
    print("Checking", repr(path), vox.active())
  File "/build/source/xontrib/voxapi.py", line 339, in active
    if not env["VIRTUAL_ENV"]:
  File "/build/source/tests/tools.py", line 123, in __getitem__
    return self._d[k]
KeyError: 'VIRTUAL_ENV'
Exception raised in event handler; ignored.
xonsh: For full traceback set: $XONSH_SHOW_TRACEBACK = True
xonsh: To log full traceback to a file set: $XONSH_TRACEBACK_LOGFILE = <filename>
Traceback (most recent call last):
  File "/nix/store/ghwc1hzg0z4118g9lxrc9hz234gi3rp2-xonsh-0.9.20/lib/python3.8/site-packages/xonsh/__amalgam__.py", line 9640, in fire
    rv = handler(**kwargs)
  File "/build/source/tests/test_vox.py", line 258, in policy
    print("Checking", repr(path), vox.active())
  File "/build/source/xontrib/voxapi.py", line 339, in active
    if not env["VIRTUAL_ENV"]:
  File "/build/source/tests/tools.py", line 123, in __getitem__
    return self._d[k]
KeyError: 'VIRTUAL_ENV'
Exception raised in event handler; ignored.
=========================== short test summary info ============================
FAILED tests/test_vox.py::test_activate - KeyError: 'VIRTUAL_ENV'
FAILED tests/test_vox.py::test_activate_non_vox_venv - KeyError: 'VIRTUAL_ENV'
FAILED tests/test_vox.py::test_path - KeyError: 'VIRTUAL_ENV'
FAILED tests/test_vox.py::test_autovox - KeyError: 'VIRTUAL_ENV'
========= 4 failed, 3891 passed, 60 skipped, 210 deselected in 35.31s ==========
builder for '/nix/store/lbdnd78na57r5b2hgkq5adhqgcgsr77k-xonsh-0.9.20.drv' failed with exit code 1
error: build of '/nix/store/lbdnd78na57r5b2hgkq5adhqgcgsr77k-xonsh-0.9.20.drv' failed
```
All four test failures seem to be caused by `KeyError: 'VIRTUAL_ENV'`:
```
=========================== short test summary info ============================
FAILED tests/test_vox.py::test_activate - KeyError: 'VIRTUAL_ENV'
FAILED tests/test_vox.py::test_activate_non_vox_venv - KeyError: 'VIRTUAL_ENV'
FAILED tests/test_vox.py::test_path - KeyError: 'VIRTUAL_ENV'
FAILED tests/test_vox.py::test_autovox - KeyError: 'VIRTUAL_ENV'
========= 4 failed, 3891 passed, 60 skipped, 210 deselected in 35.31s ==========
```
