From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] confluent-cli: update 3.17.0 -> 3.37.0, add aarch64 darwin and linux
Date: Sun, 08 Oct 2023 04:02:50 +0000
Message-ID: <259683.rc1349618634@nixpkgs.nixlore.dev>
In-Reply-To: <259683.patch.bf89fe6ab26a@nixpkgs.nixlore.dev>
References: <259683@nixpkgs.nixlore.dev> <259683.patch.bf89fe6ab26a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259683#discussion_r1349618634
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/confluent-cli/default.nix b/pkgs/development/tools/confluent-cli/default.nix
> @@ -37,7 +49,7 @@ stdenv.mkDerivation rec {
>      # build it. Get the list of supported system by looking at the list of
>      # files in the S3 bucket:
>      #
> -    #   https://s3-us-west-2.amazonaws.com/confluent.cloud?prefix=confluent-cli/archives/1.25.0/&delimiter=/%27
> -    platforms = [ "x86_64-linux" "x86_64-darwin" ];
> +    #   https://s3-us-west-2.amazonaws.com/confluent.cloud?prefix=confluent-cli/archives/3.17.0/&delimiter=/%27
> +    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" "aarch64-linux"];

In this case, couldn't it be 
```suggestion
    platforms = platforms.unix;
```
