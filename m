From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] sphinx: 5.3.0 -> 6.1.3
Date: Thu, 12 Jan 2023 15:02:31 +0000
Message-ID: <210338.c1380513343@nixpkgs.nixlore.dev>
In-Reply-To: <210338@nixpkgs.nixlore.dev>
References: <210338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210338#issuecomment-1380513343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghc's doc is not yet compatible with sphinx 6:
```
making output directory... donemarkup0m
WARNING: unknown config value 'latex_paper_size' in override, ignoring
building [mo]: targets for 0 po files that are out of date
making output directory... writing output... 
done
building [html]: targets for 158 source files that are out of date
updating environment: building [mo]: targets for 0 po files that are out of date
writing output... 
building [man]: all manpages
updating environment: [new config] 158 added, 0 changed, 0 removed
[new config] 158 added, 0 changed, 0 removed35m9.2.1-notes
reading sources... [  0%] 9.2.1-notes
Exception occurred:
  File "/nix/store/yb01fjvl9bcajwkxg76z7hpnki9a3lhq-python3.10-sphinx-6.1.3/lib/python3.10/site-packages/sphinx/ext/extlinks.py", line 103, in role
    title = caption % part
TypeError: not all arguments converted during string formatting

Exception occurred:
  File "/nix/store/yb01fjvl9bcajwkxg76z7hpnki9a3lhq-python3.10-sphinx-6.1.3/lib/python3.10/site-packages/sphinx/ext/extlinks.py", line 103, in role
    title = caption % part
TypeError: not all arguments converted during string formatting
The full traceback has been saved in /build/sphinx-err-28a6ip7g.log, if you want to report the issue to the developers.
Please also report this if it was a user error, so that a better error message can be provided next time.
A bug report can be filed in the tracker at <https://github.com/sphinx-doc/sphinx/issues>. Thanks!
The full traceback has been saved in /build/sphinx-err-q126v3tt.log, if you want to report the issue to the developers.
Please also report this if it was a user error, so that a better error message can be provided next time.
A bug report can be filed in the tracker at <https://github.com/sphinx-doc/sphinx/issues>. Thanks!
reading sources... [100%] multi-components
/build/ghc-9.2.4/utils/haddock/doc/common-errors.rst:10: WARNING: Title underline too short.

``parse error on input ‘-- $ xxx’``
----------------------------------
/build/ghc-9.2.4/utils/haddock/doc/common-errors.rst:10: WARNING: Title underline too short.

``parse error on input ‘-- $ xxx’``
----------------------------------
looking for now-outdated files... none found
pickling environment... done
checking consistency... done
preparing documents... done
make[1]: *** [docs/users_guide/ghc.mk:16: docs/users_guide/build-html/users_guide/index.html] Error 2
make[1]: *** Waiting for unfinished jobs....
make[1]: *** [docs/users_guide/ghc.mk:28: docs/users_guide/build-man/ghc.1] Error 2
writing output... [100%] multi-components
generating indices... genindex done
writing additional pages... search done
copying static files... done
copying extra files... done
dumping search index in English (code: en)... done
dumping object inventory... done
build succeeded, 2 warnings.

The HTML pages are in .build-html.
cp -R utils/haddock/doc/.build-html utils/haddock/doc/haddock
make: *** [Makefile:128: all] Error 2
error: builder for '/nix/store/cncbxxqwskjqq1lfkc0vicq2ddbq0ipy-ghc-9.2.4.drv' failed with exit code 2;
```
