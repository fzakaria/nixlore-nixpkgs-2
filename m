From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dwdwfsapi: init at 1.0.3
Date: Sun, 21 Mar 2021 16:43:11 +0000
Message-ID: <117121.rc598306011@nixpkgs.nixlore.dev>
In-Reply-To: <117121.rc598305568@nixpkgs.nixlore.dev>
References: <117121@nixpkgs.nixlore.dev> <117121.rc598305568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117121#discussion_r598306011
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dwdwfsapi/default.nix b/pkgs/development/python-modules/dwdwfsapi/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-PX1b1msaZH8HKVBo3GU7TOr8Lo7INLjjJBkDHHs6mzk=";
> +  };
> +
> +  propagatedBuildInputs = [ requests ciso8601 ];

Also you are missing `urllib3`, which gets propagated by `requests`, so this doesn't cause any error right now. And since they're not importing `urllib3` directly, I think this is fine.
