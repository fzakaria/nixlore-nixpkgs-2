From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.configargparse: test YAMLConfigFileParser
Date: Fri, 09 Dec 2022 18:57:13 +0000
Message-ID: <204405.c1344655876@nixpkgs.nixlore.dev>
In-Reply-To: <204405@nixpkgs.nixlore.dev>
References: <204405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204405#issuecomment-1344655876
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke msmtp on aarch64-darwin:

```
$ nix-env --install --attr nixpkgs.msmtp --dry-run
(dry run; not doing anything)
installing 'msmtp-1.8.22'
error: pyyaml-6.0 not supported for interpreter python2.7
(use '--show-trace' to show detailed location information)
```

It works if I revert it:

```
$ git revert 8b8b63492d607b884869b1a5f96b20abfb1544e6
hint: Waiting for your editor to close the file...
[ivan/revert-pyyaml b2da1f67ccc] Revert "python310Packages.configargparse: test YAMLConfigFileParser"
 1 file changed, 4 deletions(-)
```

```
$ nix-env --install --attr nixpkgs.msmtp --dry-run
(dry run; not doing anything)
installing 'msmtp-1.8.22'
```
