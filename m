From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] watson: 1.10.0 -> 2.0.0
Date: Tue, 06 Apr 2021 01:08:50 +0000
Message-ID: <116831.rc607421269@nixpkgs.nixlore.dev>
In-Reply-To: <116831.patch.6e7740fb0cca@nixpkgs.nixlore.dev>
References: <116831@nixpkgs.nixlore.dev> <116831.patch.6e7740fb0cca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116831#discussion_r607421269
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/watson/default.nix b/pkgs/applications/office/watson/default.nix
> @@ -4,26 +4,22 @@ with pythonPackages;
> [...]
>      installShellCompletion --bash --name watson watson.completion
>      installShellCompletion --zsh --name _watson watson.zsh-completion
>    '';
>  
> -  checkInputs = [ py pytest pytest-datafiles pytest-mock pytestrunner ];
> -  propagatedBuildInputs = [ arrow click click-didyoumean requests ];
> +  checkInputs = [ pytestCheckHook pytest-mock mock pytest-datafiles ];
> +  propagatedBuildInputs = [ arrow_v1 click click-didyoumean requests ];

```suggestion
  propagatedBuildInputs = [ arrow_1 click click-didyoumean requests ];
```
