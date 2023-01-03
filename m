From: "ChanceHarrison" <ChanceHarrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferretdb: 0.7.1 -> 0.9.0
Date: Tue, 03 Jan 2023 06:11:06 +0000
Message-ID: <202559.rc1060299180@nixpkgs.nixlore.dev>
In-Reply-To: <202559.patch.f6b16324f73d@nixpkgs.nixlore.dev>
References: <202559@nixpkgs.nixlore.dev> <202559.patch.f6b16324f73d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202559#discussion_r1060299180
X-GitHub-Login: ChanceHarrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/ferretdb/default.nix b/pkgs/servers/nosql/ferretdb/default.nix
> @@ -15,7 +15,8 @@ buildGoModule rec {
>    };
>  
>    postPatch = ''
> -    echo ${version} > internal/util/version/gen/version.txt
> +    echo v${version} > build/version/version.txt
> +    echo nixpkgs     > build/version/branch.txt

There is no `nixpkgs` branch in the FerretDB repo, right? Am I interpreting the use of the term "branch" too literally?

From [version.go](https://github.com/FerretDB/FerretDB/blob/c3230915b4462373b6591ec56aa8b13eb04215a3/build/version/version.go#L19):
```go
// The following generated text files may be present in this (build/version) directory during building:
//   - version.txt (required) contains information about the FerretDB version in a format
//     similar to `git describe` output: `v<major>.<minor>.<patch>`.
//   - commit.txt (optional) contains information about the source git commit.
//   - branch.txt (optional) contains information about the source git branch.
```
