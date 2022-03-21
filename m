From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] pulseaudio: 14.2 -> 15.0, switch to meson, enable tests
Date: Mon, 21 Mar 2022 01:11:46 +0000
Message-ID: <160097.rc830704864@nixpkgs.nixlore.dev>
In-Reply-To: <160097.patch.86b38e1ea4c4@nixpkgs.nixlore.dev>
References: <160097@nixpkgs.nixlore.dev> <160097.patch.86b38e1ea4c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160097#discussion_r830704864
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
> @@ -31,23 +35,27 @@
> [...]
>    pname = "${if libOnly then "lib" else ""}pulseaudio";
> -  version = "14.2";
> +  version = "15.0";
>  
>    src = fetchurl {
>      url = "http://freedesktop.org/software/pulseaudio/releases/pulseaudio-${version}.tar.xz";
> -    sha256 = "sha256-ddP3dCwa5EkEmkyIkA5FS4s1DsqoxUTzSIolYqn/ZvE=";
> +    sha256 = "sha256-pAuIejupjMJpdusRvbZhOYjxRbGQJNG2VVxqA8nLoaA=";

Not sure whether that is a matter of personal taste, but AFAIK keeping the `sha256` as a prefix to the hash string is frowned upon.

```suggestion
    sha256 = "pAuIejupjMJpdusRvbZhOYjxRbGQJNG2VVxqA8nLoaA";
```
