From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shared-mime-info: 1.13.1 -> 2.1
Date: Mon, 07 Jun 2021 16:10:52 +0000
Message-ID: <126050.rc646739525@nixpkgs.nixlore.dev>
In-Reply-To: <126050.patch.59adc6c5387c@nixpkgs.nixlore.dev>
References: <126050@nixpkgs.nixlore.dev> <126050.patch.59adc6c5387c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126050#discussion_r646739525
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/shared-mime-info/default.nix b/pkgs/data/misc/shared-mime-info/default.nix
> @@ -1,40 +1,59 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://gitlab.freedesktop.org/xdg/${pname}/uploads/5349e18c86eb96eee258a5c1f19122d0/${pname}-${version}.tar.xz";
> -    sha256 = "1bic8z5nz08qxv1x6zlxnx2j4cmlzm12kygrn3rrh1djqxdhma3f";
> +  src = fetchFromGitLab {
> +    domain = "gitlab.freedesktop.org";
> +    owner = "xdg";
> +    repo = "${pname}";

```suggestion
    repo = pname;
    rev = version;
```
