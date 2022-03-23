From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _1password: 1.12.2 -> 2.0.0
Date: Wed, 23 Mar 2022 18:13:12 +0000
Message-ID: <165321.rc833581977@nixpkgs.nixlore.dev>
In-Reply-To: <165321.rc832778286@nixpkgs.nixlore.dev>
References: <165321@nixpkgs.nixlore.dev> <165321.rc832778286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165321#discussion_r833581977
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password/default.nix b/pkgs/applications/misc/1password/default.nix
> @@ -1,28 +1,27 @@
> [...]
> +  inherit version;
> +  src = rec {
> +    aarch64-linux = fetch "linux_arm64" "sha256-NhCs68on8LzoeOmM5eP8LwmFaVWz6aghqtHzfUlACiA=" "zip";
> +    i686-linux = fetch "linux_386" "sha256-vCxgEBq4YVfljq2zUpvBdZUbIiam4z64P1m9OMWq1f4=" "zip";
> +    x86_64-linux = fetch "linux_amd64" "sha256-CDwrJ5ksXf9kwHobw4jvRUi1hLQzq4/yRlk+kHPN7UE=" "zip";
> +    aarch64-darwin = fetch "apple_universal" "sha256-DC9hdzRjQ9iNjbe6PfRpMXzDeInq4rYSAa2nDHQMTRo=" "pkg";
> +    x86_64-darwin = aarch64-darwin;
> +  }.${stdenv.hostPlatform.system};

@SuperSandro2000, is there an issue here? There's a source for each of the listed supported platforms:
```
platforms = [ "i686-linux" "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ];
```

Should be fine as long as that's true right? Maybe I'm missing something?
