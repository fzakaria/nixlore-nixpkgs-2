From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: include dev output as header path hint
Date: Wed, 24 Aug 2022 14:50:59 +0000
Message-ID: <182918.rc953903567@nixpkgs.nixlore.dev>
In-Reply-To: <182918.rc945388612@nixpkgs.nixlore.dev>
References: <182918@nixpkgs.nixlore.dev> <182918.rc945388612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182918#discussion_r953903567
X-GitHub-Login: jonringer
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

I dropped it because I thought it added more noise. I really dislike when I see ``'"`, as now it's already a mixture nix + bash single quote + bash double quote escaping concerns.

But I will agree that with the double quotes it's more obvious that I'm replace a single string.
