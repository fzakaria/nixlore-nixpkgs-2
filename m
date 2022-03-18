From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: dont set dotnet env vars in update scripts
Date: Fri, 18 Mar 2022 14:44:52 +0000
Message-ID: <164702.rc830069518@nixpkgs.nixlore.dev>
In-Reply-To: <164702.patch.95fd7b74e761@nixpkgs.nixlore.dev>
References: <164702@nixpkgs.nixlore.dev> <164702.patch.95fd7b74e761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164702#discussion_r830069518
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/nbxplorer/util/create-deps.sh b/pkgs/applications/blockchains/nbxplorer/util/create-deps.sh
> @@ -20,7 +20,7 @@ chmod -R +w "$tmpdir"
>  pushd "$tmpdir" > /dev/null
>  mkdir home
>  echo "Running dotnet restore for $sln"
> -HOME=home DOTNET_CLI_TELEMETRY_OPTOUT=1 \
> +HOME=home \
>    dotnet restore $customFlags -v normal --no-cache "$sln" > restore_log

but that would remove the env for this command, right?
