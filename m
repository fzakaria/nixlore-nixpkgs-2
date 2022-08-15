From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: include dev output as header path hint
Date: Mon, 15 Aug 2022 02:27:34 +0000
Message-ID: <182918.rc945388612@nixpkgs.nixlore.dev>
In-Reply-To: <182918.patch.f7557ec309ef@nixpkgs.nixlore.dev>
References: <182918@nixpkgs.nixlore.dev> <182918.patch.f7557ec309ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182918#discussion_r945388612
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aws-sdk-cpp/default.nix b/pkgs/development/libraries/aws-sdk-cpp/default.nix
> @@ -65,6 +65,14 @@ stdenv.mkDerivation rec {
> [...]
> +  '' + ''
> +    # Append the $dev output to path hints in finding Aws.h to avoid
> +    # having to pass `AWS_CORE_HEADER_FILE` explicitly to cmake configure
> +    # when using find_package(AWSSDK CONFIG)
> +    substituteInPlace cmake/AWSSDKConfig.cmake \
> +      --replace 'C:/AWSSDK/''${AWSSDK_INSTALL_INCLUDEDIR}/aws/core' \
> +        'C:/AWSSDK/''${AWSSDK_INSTALL_INCLUDEDIR}/aws/core"
> +        "${placeholder "dev"}/include/aws/core'

This is a bit confusing to follow, with the unmatching double quotes in the replacement, could you maybe add all the surrounding double quotes?

```
    substituteInPlace cmake/AWSSDKConfig.cmake \
      --replace '"C:/AWSSDK/''${AWSSDK_INSTALL_INCLUDEDIR}/aws/core"' \
        '"C:/AWSSDK/''${AWSSDK_INSTALL_INCLUDEDIR}/aws/core"
         "${placeholder "dev"}/include/aws/core"'
```
