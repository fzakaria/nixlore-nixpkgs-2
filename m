From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomobile: init at 2020-06-22
Date: Fri, 09 Apr 2021 08:56:26 +0000
Message-ID: <116747.c816533249@nixpkgs.nixlore.dev>
In-Reply-To: <116747@nixpkgs.nixlore.dev>
References: <116747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116747#issuecomment-816533249
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, because it has two sets of arguments it fails to be build directly from `pkgs`:
```
 > nix repl .                                                                               
Welcome to Nix version 2.3.10. Type :? for help.

Loading '.'...
Added 13855 variables.

nix-repl> :b pkgs.gomobile    
error: expression does not evaluate to a derivation, so I can't build it
```
Not sure if I should just pass extra `{ }` in `pkgs/top-level/all-packages.nix`, or just merge the second set of arguments into the first one.
