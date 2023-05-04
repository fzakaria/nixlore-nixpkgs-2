From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: drop leaveDotGit to not break checksums
Date: Thu, 04 May 2023 19:03:50 +0000
Message-ID: <229926.rc1185408473@nixpkgs.nixlore.dev>
In-Reply-To: <229926.rc1185260960@nixpkgs.nixlore.dev>
References: <229926@nixpkgs.nixlore.dev> <229926.rc1185260960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229926#discussion_r1185408473
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/github-runner/default.nix b/pkgs/development/tools/continuous-integration/github-runner/default.nix
> @@ -22,11 +22,13 @@ buildDotnetModule rec {
> [...]
>      hash = "sha256-w5MqFIPTCAqQjdsWdscNnH2KNwUOp5SPFesyprXUvNE=";
> -    # Required to obtain HEAD's Git commit hash
> -    leaveDotGit = true;
> +    # The git commit is read during the build:
> +    # https://github.com/actions/runner/blob/22d1938ac420a4cb9e3255e47a91c2e43c38db29/src/dir.proj#L5
> +    # But leaveDotGit actually breaks source hashes and should not be used,
> +    # github-runner still reports the correct version after all
> +    leaveDotGit = false;

> What about putting the hash in `src/dir.proj` in a `postFetch` that ends with `rm -rf $out/.git`?

That's seems like it would greatly complicate the update process because we would now also need add commit hash when updating. Users that want to know what commit the commit can just take the version tag and check what commit it correspond to.

It's actually not used for many things except some logging and telemetry:
```
src/Misc/dotnet-install.ps1
230:        CommitHash = $(if ($Data.Count -gt 1) { $Data[0] })

src/Runner.Common/HostContext.cs
228:            _userAgents.Add(new ProductInfoHeaderValue("CommitSHA", BuildConstants.Source.CommitHash));

src/Runner.Listener/Program.cs
83:                trace.Info($"Commit: {BuildConstants.Source.CommitHash}");

src/Runner.Listener/Runner.cs
76:                    _term.WriteLine(BuildConstants.Source.CommitHash);

src/Runner.Sdk/BuildConstants.cs
10:            public static readonly string CommitHash = "N/A";

src/Runner.Worker/Program.cs
35:                trace.Info($"Commit: {BuildConstants.Source.CommitHash}");

src/Test/L0/ConstantGenerationL0.cs
27:            Assert.True(BuildConstants.Source.CommitHash.Length == 40, $"CommitHash should be SHA-1 hash {BuildConstants.Source.CommitHash}");

src/dir.proj
6:            <Output TaskParameter="ConsoleOutput" PropertyName="GitInfoCommitHash" />
8:        <Message Text="Building $(Product): $(GitInfoCommitHash) --- $(PackageRuntime)" Importance="high"/>
17:            <BuildConstants Include="%20%20%20%20%20%20%20%20%20%20%20%20public static readonly string CommitHash = %22$(GitInfoCommitHash)%22%3B"/>
```
