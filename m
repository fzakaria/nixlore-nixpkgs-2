From: "Trundle" <Trundle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumiPackages.pulumi-azure-native: 1.92 -> 2.11
Date: Fri, 13 Oct 2023 23:22:51 +0000
Message-ID: <260456.c1762371746@nixpkgs.nixlore.dev>
In-Reply-To: <260456@nixpkgs.nixlore.dev>
References: <260456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260456#issuecomment-1762371746
X-GitHub-Login: Trundle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When updating a Pulumi package results in a build error, it's most likely that upstream changed how the package is built and you need to study changes made to the `Makefile`.

In this specific case, I see multiple required changes:

* The ldflags for version are missing a `v2`: `github.com/pulumi/pulumi-azure-native/v2/provider/pkg/version.Version`, plus the version value is now without a leading `v`
* Schema generation now takes the version as argument (https://github.com/pulumi/pulumi-azure-native/blob/9136030e71e0877f70b02db2054f42518935d1bd/Makefile#L258)

The latter is a bit unfortunate, because `mkPulumiPackage` currently assumes all packages are built in a similar way: https://github.com/NixOS/nixpkgs/blob/64449b8cdc6f7263ab768ca21b1d9ca6ef0595bb/pkgs/tools/admin/pulumi-packages/base.nix#L122-L127

Adding the following `postConfigure` to `pulumi-azure-native` (overriding `mkPulumiPackage`'s `postConfigure`) makes the build succeed, but I haven't checked whether the result actually works:

```nix
  postConfigure = ''
    pushd ..

    chmod +w . provider/cmd/${cmdRes} sdk/
    chmod -R +w reports/ versions/
    mkdir bin
    ${cmdGen} schema ${version}

    cp bin/schema-full.json provider/cmd/${cmdRes}
    cp bin/metadata-compact.json provider/cmd/${cmdRes}

    popd

    VERSION=v${version} go generate cmd/${cmdRes}/main.go
  '';
```
