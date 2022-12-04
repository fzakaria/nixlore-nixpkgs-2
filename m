From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mip: init at 1.14.1
Date: Sun, 04 Dec 2022 00:38:51 +0000
Message-ID: <197222.rc1038889626@nixpkgs.nixlore.dev>
In-Reply-To: <197222.rc1038789740@nixpkgs.nixlore.dev>
References: <197222@nixpkgs.nixlore.dev> <197222.rc1038789740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197222#discussion_r1038889626
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mip/default.nix b/pkgs/development/python-modules/mip/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  pname = "mip";
> +  version = "1.14.1";
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "6efa66e6f529d797dbbff4b0d4bc7bd22840ed51ec494cf0173a050c6f8ec353";

Sorry, I was not aware that SRI hashes are now the recommended practice, also because the prefetcher does not seem to support that output and I had to pass through the experimental `nix` command in order to convert the hash.

Updating to an SRI hash now.
