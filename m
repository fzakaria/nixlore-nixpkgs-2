From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php80: fix on darwin
Date: Wed, 10 Mar 2021 07:27:25 +0000
Message-ID: <115487.c795017038@nixpkgs.nixlore.dev>
In-Reply-To: <115487@nixpkgs.nixlore.dev>
References: <115487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115487#issuecomment-795017038
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build log: http://ix.io/2Sjy


```ShellSession
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/115487/head:refs/nixpkgs-review/1
From https://github.com/NixOS/nixpkgs
   2f0c3e013f9..04d7d1c0fa8  master                -> refs/nixpkgs-review/0
 + 64a19cfe3cc...3a244cb7068 refs/pull/115487/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /Users/siraben/.cache/nixpkgs-review/pr-115487-2/nixpkgs 04d7d1c0fa8dffda4e270a56ac99b6698fb707d1
Preparing worktree (detached HEAD 04d7d1c0fa8)
Updating files: 100% (24826/24826), done.
HEAD is now at 04d7d1c0fa8 Merge pull request #115693 from r-ryantm/auto-update/whois
$ git merge --no-commit 3a244cb7068883c8a544d28dc84147a48f4349fe
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /Users/siraben/.cache/nixpkgs-review/pr-115487-2/build.nix
error: --- Error ---------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
builder for '/nix/store/99m7v19iykz3d145aq3dfa7ldk6d80xm-php-opcache-8.0.2.drv' failed with exit code 2; last 10 log lines:
  revalidate_path 01: OPCache must cache only resolved real paths when revalidate_path is set [tests/revalidate_path_01.phpt]
  =====================================================================
  
  You may have found a problem in PHP.
  This report can be automatically sent to the PHP QA team at
  http://qa.php.net/reports and http://news.php.net/php.qa.reports
  This gives us a better understanding of PHP's behavior.
  If you don't want to send the report immediately you can choose
  option "s" to save it. You can then email it to qa-reports@lists.php.net later.
  Do you want to send this report now? [Yns]: make: *** [Makefile:133: test] Error 1
error: --- Error ---------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
1 dependencies of derivation '/nix/store/rib10rmkd8417a1n6cl08axp2p43qbah-php-extra-init-8.0.2.ini.drv' failed to build
error: --- Error ---------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
1 dependencies of derivation '/nix/store/7zjcai94pqfmw4yn73gczh7gnyxwd8kc-php-with-extensions-8.0.2.drv' failed to build
error: --- Error ---------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
1 dependencies of derivation '/nix/store/6b1n80ns0vmw149jakj51a8ia9xikqwp-env.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/115487

1 package failed to build:
php80

error: --- Error ---------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
build log of '/nix/store/7zjcai94pqfmw4yn73gczh7gnyxwd8kc-php-with-extensions-8.0.2.drv' is not available
Posting result comment on https://github.com/NixOS/nixpkgs/pull/115487
$ nix-shell /Users/siraben/.cache/nixpkgs-review/pr-115487-2/shell.nix

```
