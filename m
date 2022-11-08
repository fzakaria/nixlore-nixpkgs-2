From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teensy-loader-cli: 2.1+unstable=2021-04-10 -> 2.2
Date: Tue, 08 Nov 2022 11:22:24 +0000
Message-ID: <198461.rc1016489059@nixpkgs.nixlore.dev>
In-Reply-To: <198461.patch.dd9e76c1af4e@nixpkgs.nixlore.dev>
References: <198461@nixpkgs.nixlore.dev> <198461.patch.dd9e76c1af4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198461#discussion_r1016489059
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/teensy-loader-cli/default.nix b/pkgs/development/embedded/teensy-loader-cli/default.nix
> @@ -8,13 +8,13 @@
> [...]
> +  version = "2.2";
>  
>    src = fetchFromGitHub {
>      owner = "PaulStoffregen";
>      repo = "teensy_loader_cli";
> -    rev = "9dbbfa3b367b6c37e91e8a42dae3c6edfceccc4d";
> -    sha256 = "lQ1XtaWPr6nvE8NArD1980QVOH6NggO3FlfsntUjY7s=";
> +    rev = "${version}";

Needless interpolation.

```suggestion
    rev = "version";
```

Or in rec-less fashion:

```suggestion
    rev = finalAttrs.version;
```
