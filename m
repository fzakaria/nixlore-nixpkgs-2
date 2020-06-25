From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyspinel: fix build
Date: Thu, 25 Jun 2020 16:07:30 +0000
Message-ID: <90108.rc445671718@nixpkgs.nixlore.dev>
In-Reply-To: <90108.patch.ea4d9179b33c@nixpkgs.nixlore.dev>
References: <90108@nixpkgs.nixlore.dev> <90108.patch.ea4d9179b33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90108#discussion_r445671718
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyspinel/default.nix b/pkgs/development/python-modules/pyspinel/default.nix
> @@ -1,15 +1,21 @@
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "5cbfd0f6e9ef3b5cd3a4e72a9a0cee1fe50d518b43746be07a1fd17e883328c2";
> +  src = fetchFromGitHub {
> +    owner = "openthread";
> +    repo = pname;
> +    rev = "master";  # no releases since 2018

master isn't a stable rev, please use a commit hash
