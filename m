From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dateparser: run tests
Date: Tue, 16 Mar 2021 09:53:32 +0000
Message-ID: <115843.rc595013802@nixpkgs.nixlore.dev>
In-Reply-To: <115843.rc594735633@nixpkgs.nixlore.dev>
References: <115843@nixpkgs.nixlore.dev> <115843.rc594735633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115843#discussion_r595013802
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dateparser/default.nix b/pkgs/development/python-modules/dateparser/default.nix
> @@ -1,61 +1,54 @@
> [...]
> +    repo = "dateparser";
> +    rev = "v${version}";
> +    sha256 = "0i6ci14lqfsqrmaif57dyilrjbxzmbl98hps1b565gkiy1xqmjhl";
> +  };
>  
>    propagatedBuildInputs = [
>      # install_requires
>      dateutil pytz regex tzlocal

Most python packages don't get there requires right. If it is not required at runtime it should be build or nativeBuildInputs depending if it is executed. If it is required at runtime this is fine.
