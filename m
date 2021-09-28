From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDotnetModule: init
Date: Tue, 28 Sep 2021 16:07:25 +0000
Message-ID: <139222.c929370409@nixpkgs.nixlore.dev>
In-Reply-To: <139222@nixpkgs.nixlore.dev>
References: <139222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139222#issuecomment-929370409
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with non-deterministic builds for ryujinx seems to have been fixed by using the `-p:Deterministic=true` and `-p:ContinuousIntegrationBuild=true` flags, as described in the last sentence [here](https://github.com/dotnet/sourcelink/blob/1ca09f079b12727cd4b1e49278a5e7e893d0ea1b/docs/README.md#deterministicsourcepaths).

`discordchatexporter-cli` still doesn't seem to deterministically compile, for reasons I don't quite understand. It generates a store path with the same exact hash, and `diff -r` cannot seem to find any differences between the two `$out` directories.

I have also passed the `--disable-parallel` flag to `dotnet restore` when parallel building is disabled.
