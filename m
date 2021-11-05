From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: disable some potentially failing s3fs tests
Date: Fri, 05 Nov 2021 21:58:13 +0000
Message-ID: <144800.rc743998431@nixpkgs.nixlore.dev>
In-Reply-To: <144800.patch.ab269d980ef8@nixpkgs.nixlore.dev>
References: <144800@nixpkgs.nixlore.dev> <144800.patch.ab269d980ef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144800#discussion_r743998431
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -171,11 +171,39 @@ stdenv.mkDerivation rec {
> [...]
> +        "TestS3FSGeneric.OpenInputFile"
> +        "TestS3FSGeneric.OpenInputFileAsync"
> +        "TestS3FSGeneric.OpenInputFileWithFileInfo"
> +        "TestS3FSGeneric.OpenInputStream"
> +        "TestS3FSGeneric.OpenInputStreamAsync"
> +        "TestS3FSGeneric.OpenInputStreamWithFileInfo"
> +        "TestS3FSGeneric.OpenOutputStream"
> +        "TestS3FSGeneric.SpecialChars"

I believe, gtest supports globbing.
```suggestion
        "TestS3FSGeneric.*"
```
