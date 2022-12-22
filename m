From: "utybo" <utybo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gradle: use gradle properties instead of wrapper
Date: Thu, 22 Dec 2022 18:53:03 +0000
Message-ID: <207308.rc1055763129@nixpkgs.nixlore.dev>
In-Reply-To: <207308.patch.7157bd797b11@nixpkgs.nixlore.dev>
References: <207308@nixpkgs.nixlore.dev> <207308.patch.7157bd797b11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207308#discussion_r1055763129
X-GitHub-Login: utybo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -131,13 +152,15 @@ rec {
>      nativeVersion = "0.22-milestone-24";
>      sha256 = "0jwycvzv8a5v2bhg5d8zccr2csr3sf9y5mrr9d2ap44p09a8r9kv";
>      defaultJava = jdk17;
> +    runToolchainTest = true;

Maybe this could be replaced by a `hasToolchainSupport` that:

- If true, enables the test for toolchains
- If false, prevents users from setting `javaToolchains` to anything other than an empty list
