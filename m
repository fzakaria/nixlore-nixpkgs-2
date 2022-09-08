From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Thu, 08 Sep 2022 11:57:54 +0000
Message-ID: <190129.rc965863266@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc965465496@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc965465496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r965863266
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sdk/0001-make-tarball-deterministic.patch b/pkgs/development/compilers/dotnet/sdk/0001-make-tarball-deterministic.patch
> @@ -0,0 +1,57 @@
> [...]
> +--- a/src/SourceBuild/Arcade/src/Tarball_WriteSourceRepoProperties.cs
> ++++ b/src/SourceBuild/Arcade/src/Tarball_WriteSourceRepoProperties.cs
> +@@ -105,7 +105,7 @@ private static DerivedVersion GetVersionInfo(string version, string commitCount)
> +                 if (releaseParts.Length == 2)
> +                 {
> +                     // NuGet does this - arbitrary build IDs
> +-                    return new DerivedVersion { OfficialBuildId = DateTime.Now.ToString("yyyyMMdd.1"), PreReleaseVersionLabel = releaseParts[0] };
> ++                    return new DerivedVersion { OfficialBuildId = "20220101.1", PreReleaseVersionLabel = releaseParts[0] };

I should have put a TODO here. I needed to set it to a valid date to keep the rest of the build system happy, but the value shouldn't really matter. I'm not sure where we'd get a suitable date to use instead...
