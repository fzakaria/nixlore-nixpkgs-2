From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix compiling and linking the php plugin in uwsgi
Date: Mon, 21 Dec 2020 21:02:08 +0000
Message-ID: <97536.c749194198@nixpkgs.nixlore.dev>
In-Reply-To: <97536@nixpkgs.nixlore.dev>
References: <97536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97536#issuecomment-749194198
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, just as a heads up I am having an issue with nixpkgs-review related to this PR:

```
$ nix-env -f /home/fabian/.cache/nixpkgs-review/pr-107345/nixpkgs -qaP --xml --out-path --show-trace
error: --- TypeError ----------------------------------------------------------------------------------------------------------- nix-env
at: (97:29) in file: /home/fabian/.cache/nixpkgs-review/pr-107345/nixpkgs/pkgs/servers/uwsgi/default.nix

    96|   # the hack works in coordination with ./additional-php-ldflags.patch
    97|   UWSGICONFIG_PHP_LDFLAGS = lib.optionalString (builtins.any (x: x.name == "php") needed)
      |                             ^
    98|         lib.concatStringsSep "," [

attempt to call something which is not a function but a string
```
