From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: use setup hooks
Date: Sat, 29 Jan 2022 02:39:16 +0000
Message-ID: <155257.rc794987359@nixpkgs.nixlore.dev>
In-Reply-To: <155257@nixpkgs.nixlore.dev>
References: <155257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155257#discussion_r794987359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-dotnet-module/hooks/dotnet-fixup-hook.sh b/pkgs/build-support/build-dotnet-module/hooks/dotnet-fixup-hook.sh
> @@ -0,0 +1,42 @@
> [...]
> +}
> +
> +dotnetFixupHook() {
> +    echo "Executing dotnetFixupPhase"
> +
> +    if [ ! -z "${executables-}" ]; then
> +        for executable in $executables; do
> +            execPath="$out/lib/${pname}/$executable"

I think there should be a way to override this if pname does not match the lib name.
