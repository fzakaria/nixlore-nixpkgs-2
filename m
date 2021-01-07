From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sip_5: init at 5.5.0
Date: Thu, 07 Jan 2021 12:22:56 +0000
Message-ID: <108041.rc553295585@nixpkgs.nixlore.dev>
In-Reply-To: <108041.rc553279400@nixpkgs.nixlore.dev>
References: <108041@nixpkgs.nixlore.dev> <108041.rc553279400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108041#discussion_r553295585
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
> @@ -69,8 +86,7 @@ in buildPythonPackage rec {
>  
>    propagatedBuildInputs = [
>      dbus-python
> -    sip
> -  ] ++ lib.optional (!isPy3k) enum34;
> +  ] ++ (if isPy3k then [pyqt5_sip] else [sip enum34]);

Fixed
