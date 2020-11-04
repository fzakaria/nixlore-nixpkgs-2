From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pandas: 1.1.1 -> 1.1.4 & cleanup
Date: Wed, 04 Nov 2020 20:04:54 +0000
Message-ID: <98162.rc517600042@nixpkgs.nixlore.dev>
In-Reply-To: <98162.patch.0e084164753b@nixpkgs.nixlore.dev>
References: <98162@nixpkgs.nixlore.dev> <98162.patch.0e084164753b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98162#discussion_r517600042
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
> @@ -123,19 +129,17 @@ in buildPythonPackage rec {
> [...]
>  
> -  meta = {
> +  meta = with stdenv.lib; {
>      # https://github.com/pandas-dev/pandas/issues/14866
>      # pandas devs are no longer testing i686 so safer to assume it's broken
>      broken = stdenv.isi686;
>      homepage = "https://pandas.pydata.org/";
> +    changelog = "https://pandas.pydata.org/docs/whatsnew/index.html";

Wasn't even aware we track these. Just read up in the manual that it "may use expansion to refer to the correct changelog". So we could use:" https://pandas.pydata.org/docs/whatsnew/v${version}.html" here.
