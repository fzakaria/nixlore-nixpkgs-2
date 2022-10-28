From: "red-hood" <red-hood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: fix missing quotes for admin password
Date: Fri, 28 Oct 2022 23:14:11 +0000
Message-ID: <195142.c1295630503@nixpkgs.nixlore.dev>
In-Reply-To: <195142@nixpkgs.nixlore.dev>
References: <195142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195142#issuecomment-1295630503
X-GitHub-Login: red-hood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay, but it took some time to dig deeper and understand the layers of nix, python and shell used in the tests. I created the changes necessary to support arbitrary combination of quotes on a separate branch: https://github.com/NixOS/nixpkgs/compare/master...red-hood:nixpkgs:feat_keycloak_pwquote
I personally think that the combination of string templating in layers of three different languages makes these changes quite hard to read and to maintain. I would therefore opt for just quoting the variable in single quotes and add a statement in the documentation not to use any single quotes in the password.
