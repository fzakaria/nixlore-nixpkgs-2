From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.dropbox: 11.29.0 -> 11.30.0
Date: Thu, 21 Apr 2022 15:37:30 +0000
Message-ID: <169585.rc855324999@nixpkgs.nixlore.dev>
In-Reply-To: <169585.rc855280419@nixpkgs.nixlore.dev>
References: <169585@nixpkgs.nixlore.dev> <169585.rc855280419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169585#discussion_r855324999
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dropbox/default.nix b/pkgs/development/python-modules/dropbox/default.nix
> @@ -11,16 +11,16 @@
> [...]
>    disabled = pythonOlder "3.7";
>  
>    src = fetchFromGitHub {
>      owner = "dropbox";
>      repo = "dropbox-sdk-python";
> -    rev = "v${version}";
> -    sha256 = "sha256-TKJb34hJYzZtQcqgopLpN8c1utWCNjmev9epY+hYU7M=";
> +    rev = "refs/tags/v${version}";

https://github.com/NixOS/nixpkgs/pull/169285#discussion_r853029123

I did saw this exactly behavior in a package that I maintain (`uasm`), so maybe it is better to keep `refs/tags/` prefix.

But anyway, either way is fine. I think the cases where this is an issue is mostly repos that have maintenance branches with the same names as release tags.
