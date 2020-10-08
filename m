From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyotp: Disable on Python27
Date: Thu, 08 Oct 2020 22:11:31 +0000
Message-ID: <100023.rc502041030@nixpkgs.nixlore.dev>
In-Reply-To: <100023.patch.7a348085020e@nixpkgs.nixlore.dev>
References: <100023@nixpkgs.nixlore.dev> <100023.patch.7a348085020e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100023#discussion_r502041030
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyotp/default.nix b/pkgs/development/python-modules/pyotp/default.nix
> @@ -1,14 +1,19 @@
> [...]
> +  disabled = isPy27;
>  
>    src = fetchPypi {
>      inherit pname version;
>      sha256 = "01eceab573181188fe038d001e42777884a7f5367203080ef5bda0e30fe82d28";
>    };
>  
> +  checkInputs = [ urllib3 ];

Where does this dependency come from?
