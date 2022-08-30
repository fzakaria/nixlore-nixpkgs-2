From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stacer: init at 1.1.0
Date: Tue, 30 Aug 2022 19:33:42 +0000
Message-ID: <188986.rc958857502@nixpkgs.nixlore.dev>
In-Reply-To: <188986.patch.789d1d424825@nixpkgs.nixlore.dev>
References: <188986@nixpkgs.nixlore.dev> <188986.patch.789d1d424825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188986#discussion_r958857502
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/stacer/default.nix b/pkgs/tools/system/stacer/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "oguzhaninan";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0qndzzkbq6abapvwq202kva8j619jdn9977sbqmmfs9zkjz4mbsd";
> +  };
> +

```suggestion
  postPatch = ''
    substituteInPlace stacer/Managers/app_manager.cpp \
      --replace 'qApp->applicationDirPath() + "/translations"' \
                'QStandardPaths::locate(QStandardPaths::AppDataLocation, "translations", QStandardPaths::LocateDirectory)'
  '';

```
