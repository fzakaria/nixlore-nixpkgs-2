From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: 0.115.6 -> 0.116.2; python3Packages.voluptuous: 0.11.7 -> 0.12.0; pythonPackages.yeelight: 0.5.3 -> 0.5.4
Date: Fri, 09 Oct 2020 05:37:29 +0000
Message-ID: <99986.rc502199112@nixpkgs.nixlore.dev>
In-Reply-To: <99986.patch.5a9a3143fc41@nixpkgs.nixlore.dev>
References: <99986@nixpkgs.nixlore.dev> <99986.patch.5a9a3143fc41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99986#discussion_r502199112
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -88,50 +83,108 @@ in with py.pkgs; buildPythonApplication rec {
> [...]
> -    sha256 = "07j54glcpa5ngkr0pwdg44f8gas3jz3nh653mr5sb5wg7xspgcr8";
> +    sha256 = "182iw9dbz15zj47npvpxp531q3wdw81qnsy663d2bkvqlqszbiw5";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      #  Fix group tests when run in parallel, remove >= 0.117.0
> +      url = "https://github.com/home-assistant/core/pull/41446.patch";

please use a stable uri (could be force pushed to)
```suggestion
      url = "https://github.com/home-assistant/core/commit/896f64d02b311b313fe04bff366be452381be49d.patch";
```
