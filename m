From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unit: 1.26.1 -> 1.27.0
Date: Tue, 21 Jun 2022 18:56:47 +0000
Message-ID: <176063.c1162196716@nixpkgs.nixlore.dev>
In-Reply-To: <176063@nixpkgs.nixlore.dev>
References: <176063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176063#issuecomment-1162196716
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break the test:
```
error: cannot coerce a list to a string

       at /home/andy/.cache/nixpkgs-review/pr-176063/nixpkgs/nixos/tests/web-servers/unit-php.nix:21:27:

           20|           index = "info.php";
           21|           options.file = "${pkgs.unit.usedPhp80}/lib/php.ini";
             |                           ^
           22|         };
(use '--show-trace' to show detailed location information)
```
not sure why, tbh. Works on master though.
