From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portfolio-filemanager: init at 0.9.10
Date: Fri, 19 Mar 2021 21:54:25 +0000
Message-ID: <116259.c803155721@nixpkgs.nixlore.dev>
In-Reply-To: <116259@nixpkgs.nixlore.dev>
References: <116259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116259#issuecomment-803155721
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> use `buildPythonApplication` and `python3Packages` instead of `python3.pkgs.` like here https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/misc/flashfocus/default.nix

No. If you want to override a package, you actually override `python3`. That's why passing `python3` feels more natural. Also, in case you ever need `python3` in the future, this is the way to go to avoid changing the interface for people who override something.
