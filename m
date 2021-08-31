From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.protonup: init at 0.1.4
Date: Tue, 31 Aug 2021 15:55:36 +0000
Message-ID: <135948.rc699463049@nixpkgs.nixlore.dev>
In-Reply-To: <135948.r742915818@nixpkgs.nixlore.dev>
References: <135948@nixpkgs.nixlore.dev> <135948.r742915818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135948#discussion_r699463049
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/protonup/default.nix b/pkgs/tools/package-management/protonup/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    substituteInPlace setup.cfg \
> +      --replace "argparse" ""
> +  '';
> +
> +  propagatedBuildInputs = [ requests configparser ];
> +
> +  doCheck = false; # protonup does not have any tests
> +  pythonImportsCheck = [ "requests" "argparse" "configparser" ];

`pythonImportsCheck` for other modules should be handled by themself.

```suggestion
  pythonImportsCheck = [ "protonup" ];
```
