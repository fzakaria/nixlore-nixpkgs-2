From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcoredbg: init at 1.2.0-825
Date: Mon, 23 Nov 2020 21:29:13 +0000
Message-ID: <103940.rc529008187@nixpkgs.nixlore.dev>
In-Reply-To: <103940@nixpkgs.nixlore.dev>
References: <103940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103940#discussion_r529008187
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/netcoredbg/create_deps.sh b/pkgs/development/tools/misc/netcoredbg/create_deps.sh
> @@ -0,0 +1,34 @@
> [...]
> +cd $CHECKOUT_PATH/src
> +dotnet nuget locals all --clear
> +dotnet restore -v normal --no-cache debug/netcoredbg/SymbolReader.csproj --use-lock-file -r linux-x64
> +
> +# Use the lockfiles to make a file with two columns: name and version number
> +# for all possible package dependencies
> +cd $SCRIPTDIR
> +echo "" > all_versions.txt

```suggestion
touch all_versions.txt
```
