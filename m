From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.notmuch2: fix cross compilation
Date: Fri, 07 Apr 2023 06:41:05 +0000
Message-ID: <224934.rc1160476137@nixpkgs.nixlore.dev>
In-Reply-To: <224934.rc1159439340@nixpkgs.nixlore.dev>
References: <224934@nixpkgs.nixlore.dev> <224934.rc1159439340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224934#discussion_r1160476137
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notmuch2/default.nix b/pkgs/development/python-modules/notmuch2/default.nix
> @@ -13,7 +14,12 @@ buildPythonPackage {
>  
>    sourceRoot = "notmuch-${notmuch.version}/bindings/python-cffi";
>  
> -  buildInputs = [ python notmuch cffi ];
> +  nativeBuildInputs = [
> +    python3Packages.cffi

26f5078521d07579a6b76a52dd04d6f0dda50567
