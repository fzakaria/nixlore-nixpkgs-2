From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gphotos-sync: 3.04 -> 3.1.2
Date: Sat, 13 May 2023 02:12:53 +0000
Message-ID: <231480.rc1192901138@nixpkgs.nixlore.dev>
In-Reply-To: <231480.patch.7ecb6dffd289@nixpkgs.nixlore.dev>
References: <231480@nixpkgs.nixlore.dev> <231480.patch.7ecb6dffd289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231480#discussion_r1192901138
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/gphotos-sync/default.nix b/pkgs/tools/backup/gphotos-sync/default.nix
> @@ -30,36 +16,36 @@ py.pkgs.buildPythonApplication rec {
> [...]
>      ./skip-network-tests.patch
>    ];
>  
> -  propagatedBuildInputs = with py.pkgs; [
> +  postPatch = ''
> +    sed -i 's/psutil==5.9.4/psutil/' setup.cfg
> +    sed -i 's/exif==1.6.0/exif/' setup.cfg
> +    '';

You may use `pythonRelaxDepsHook`
