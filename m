From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protoc-gen-twirp_typescript: updated to latest (last) version
Date: Sun, 25 Jun 2023 22:18:00 +0000
Message-ID: <198269.rc1241301243@nixpkgs.nixlore.dev>
In-Reply-To: <198269.patch.37c12cbd33fb@nixpkgs.nixlore.dev>
References: <198269@nixpkgs.nixlore.dev> <198269.patch.37c12cbd33fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198269#discussion_r1241301243
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoc-gen-twirp_typescript/default.nix b/pkgs/development/tools/protoc-gen-twirp_typescript/default.nix
> @@ -2,23 +2,24 @@
> [...]
>  
>    meta = with lib; {
>      description = "Protobuf Plugin for Generating a Twirp Typescript Client";
>      homepage = "https://github.com/larrymyers/protoc-gen-twirp_typescript";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ jojosch ];
> +    maintainers = with maintainers; [ jojosch dgollings ];
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = with platforms; [ linux darwin ];
```
this does essentially do the same thing but is easier to read
