From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ete3: init at 3.1.2
Date: Mon, 24 Jan 2022 20:27:17 +0000
Message-ID: <150972.rc791125066@nixpkgs.nixlore.dev>
In-Reply-To: <150972.patch.1d1dc0303895@nixpkgs.nixlore.dev>
References: <150972@nixpkgs.nixlore.dev> <150972.patch.1d1dc0303895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150972#discussion_r791125066
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ete3/default.nix b/pkgs/development/python-modules/ete3/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  doCheck = false; # Tests are (i) not 3.x compatible, (ii) broken under 2.7
> +  pythonImportsCheck = [ "ete3" ];
> +
> +  propagatedBuildInputs = [ six numpy ]
> +                          ++ lib.optional withTreeVisualization (if isPy3k then pyqt5 else pyqt4)
> +                          ++ lib.optional withXmlSupport lxml;
> +
> +  meta = with lib; {

`meta.maintainers` seems to be missing
