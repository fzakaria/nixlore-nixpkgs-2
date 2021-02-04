From: "duijf" <duijf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.markdown2: 2.3.6 -> 2.4.0
Date: Thu, 04 Feb 2021 17:44:23 +0000
Message-ID: <111676.rc570420547@nixpkgs.nixlore.dev>
In-Reply-To: <111676.rc570404617@nixpkgs.nixlore.dev>
References: <111676@nixpkgs.nixlore.dev> <111676.rc570404617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111676#discussion_r570420547
X-GitHub-Login: duijf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdown2/default.nix b/pkgs/development/python-modules/markdown2/default.nix
> @@ -1,15 +1,23 @@
> [...]
> -    inherit pname version;
> -    extension = "zip";
> -    sha256 = "08a124043aa0ad36ba2136239547d5011a2b770278abb11a5609611e0040ea05";
> +  # PyPI does not contain tests, so using GitHub instead.
> +  src = fetchFromGitHub {
> +    owner = "trentm";
> +    repo = "python-markdown2";
> +    rev = "${version}";

Thanks! Fixed.

(I did check my changes with `nixpkgs-review` myself but this suggestion didn't show up. I guess I was using an older version that didn't have this check yet)
