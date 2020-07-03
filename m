From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: 5.6.4 -> 6.5.1
Date: Fri, 03 Jul 2020 15:40:50 +0000
Message-ID: <92103.rc449638952@nixpkgs.nixlore.dev>
In-Reply-To: <92103.patch.c1a3a55fe6ef@nixpkgs.nixlore.dev>
References: <92103@nixpkgs.nixlore.dev> <92103.patch.c1a3a55fe6ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92103#discussion_r449638952
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -51,7 +51,17 @@ rec {
> [...]
> +  gradle_latest = gradle_6_5;
> +
> +  gradle_6_5 = gradleGen rec {
> +    name = "gradle-6.5.1";
> +    nativeVersion = "0.22";
> +
> +    src = fetchurl {
> +      url = "http://services.gradle.org/distributions/${name}-bin.zip";

```suggestion
      url = "https://services.gradle.org/distributions/${name}-bin.zip";
```

I get a 403 for that URL as well, but if I change this to use HTTPS it works:

```
❯ nix-prefetch-url http://services.gradle.org/distributions/gradle-6.5.1-bin.zip 
[0.0 MiB DL]
error: unable to download 'http://services.gradle.org/distributions/gradle-6.5.1-bin.zip': HTTP error 403
❯ nix-prefetch-url https://services.gradle.org/distributions/gradle-6.5.1-bin.zip
[97.6 MiB DL]
path is '/nix/store/fk10bkypfhjnsgsc2b2lyxxpnqpghs31-gradle-6.5.1-bin.zip'
0jmmipjh4fbsn92zpifa5cqg5ws2a4ha0s4jzqhrg4zs542x79sh
```

```
