From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: improve rid handling
Date: Mon, 23 Jan 2023 13:30:56 +0000
Message-ID: <194276.rc1084059570@nixpkgs.nixlore.dev>
In-Reply-To: <194276.rc1070410705@nixpkgs.nixlore.dev>
References: <194276@nixpkgs.nixlore.dev> <194276.rc1070410705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194276#discussion_r1084059570
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hooks/dotnet-install-hook.sh
> @@ -7,17 +7,20 @@ dotnetInstallHook() {
>      runHook preInstall
>  
>      if [ "${selfContainedBuild-}" ]; then
> -        dotnetInstallFlags+=("--self-contained")
> +        dotnetInstallFlags+=(--runtime "@runtimeId@" "--self-contained")

Sorry for the late reply, but `--self-contained` without '--runtime' results in:

```
/nix/store/0jarb9qww0jg62lw6mlkjgs9fx3gxw98-dotnet-sdk-6.0.300/sdk/6.0.300/Sdks/Microsoft.NET.Sdk/targets/Microsoft.NET.RuntimeIdentifierInference.targets(151,5): error NETSDK1031: It is not supported to build or publish a self-contained application without specifying a RuntimeIdentifier. You must either specify a RuntimeIdentifier or set SelfContained to false. [/home/davidm/tmp/tmp.csproj]
```

`--no-self-contained` works without a runtime id.  Presumably the rid only applies when making a self-contained executable.
