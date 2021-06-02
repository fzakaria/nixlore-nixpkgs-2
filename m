From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Update python3Packages.{markupsafe,jinja2,itsdangerous,werkzeug,flask,click}
Date: Wed, 02 Jun 2021 19:36:50 +0000
Message-ID: <125414.rc644266145@nixpkgs.nixlore.dev>
In-Reply-To: <125414.patch.c405b17666c2@nixpkgs.nixlore.dev>
References: <125414@nixpkgs.nixlore.dev> <125414.patch.c405b17666c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125414#discussion_r644266145
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/click/default.nix b/pkgs/development/python-modules/click/default.nix
> @@ -1,20 +1,33 @@
> [...]
>    pname = "click";
> -  version = "7.1.2";
> +  version = "8.0.1";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "d2b5255c7c6349bc1bd1e59e08cd12acbbd63ce649f2588755783aa94dfb6b1a";
> +    sha256 = "0ymdyf37acq4qxh038q0xx44qgj6y2kf0jd0ivvix6qij88w214c";

It doesn't look like you're using the scraped/published SHA256's from pypi.org: e.g. https://pypi.org/project/click/8.0.1/#copy-hash-modal-d0461d48-855f-4668-bdc8-8e742a09f958. Would you be able to use those instead? They should evaluate to the same, I guess Nix's standard representation is a little different.

Reasons to use the published SHA's, IMHO:
* **Users can more readily validate these against PyPi and check the source integrity**
* Maybe something to do with making it scraping-friendly (both for updating nixpkgs & any downstream).
