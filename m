From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: fixed not being able to disable phpdbgSupport
Date: Wed, 28 Apr 2021 08:46:37 +0000
Message-ID: <114175.c828273459@nixpkgs.nixlore.dev>
In-Reply-To: <114175@nixpkgs.nixlore.dev>
References: <114175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114175#issuecomment-828273459
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work fine with all supported PHP versions. Building
```nix
{ pkgs ? import <nixpkgs> {} }:

map (php: php.override {
  phpdbgSupport = false;
}) [
  pkgs.php73
  pkgs.php74
  pkgs.php80
]
```
gives three PHP packages without `phpdbg`.
