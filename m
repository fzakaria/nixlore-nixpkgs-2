From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: allow fetching dependencies at compile time
Date: Mon, 22 Aug 2022 23:54:05 +0000
Message-ID: <162548.rc952021955@nixpkgs.nixlore.dev>
In-Reply-To: <162548.rc926027277@nixpkgs.nixlore.dev>
References: <162548@nixpkgs.nixlore.dev> <162548.rc926027277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162548#discussion_r952021955
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-validate-lockfile.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-validate-lockfile.sh
> @@ -0,0 +1,70 @@
> [...]
> +    if [[ ! -f "${lockfilePath-}" ]]; then
> +        echo "Could not locate the lockfile! Consider setting \"dontDotnetValidateLockfile\""
> +        exit 1
> +    fi
> +
> +    lockfileVersion="$(jq ".version" < "${lockfilePath}")"
> +
> +    if (( "${lockfileVersion}" != 1 )); then

Done, thanks for the review!
