From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-language-server: 2021-05-20 -> 2021-09-08, use buildDotnetModule
Date: Thu, 04 Nov 2021 00:02:43 +0000
Message-ID: <144165.rc742434532@nixpkgs.nixlore.dev>
In-Reply-To: <144165.patch.d820154199fc@nixpkgs.nixlore.dev>
References: <144165@nixpkgs.nixlore.dev> <144165.patch.d820154199fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144165#discussion_r742434532
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/dotnet-modules/python-language-server/updater.sh b/pkgs/development/dotnet-modules/python-language-server/updater.sh
> @@ -0,0 +1,22 @@
> [...]
> +pushd "$src"
> +
> +mkdir ./nuget_tmp.packages
> +dotnet restore src/LanguageServer/Impl/Microsoft.Python.LanguageServer.csproj --packages ./nuget_tmp.packages
> +
> +nuget-to-nix ./nuget_tmp.packages > "$deps_file"
> +
> +popd

Unnecessary `popd`
