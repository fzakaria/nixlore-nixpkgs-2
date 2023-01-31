From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsane: fix src location
Date: Tue, 31 Jan 2023 19:55:51 +0000
Message-ID: <213830.rc1092412251@nixpkgs.nixlore.dev>
In-Reply-To: <213830.patch.2b6a0352c575@nixpkgs.nixlore.dev>
References: <213830@nixpkgs.nixlore.dev> <213830.patch.2b6a0352c575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213830#discussion_r1092412251
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/xsane.nix b/pkgs/applications/graphics/sane/xsane.nix
> @@ -10,15 +10,19 @@
> [...]
> -  src = fetchurl {
> -    url = "http://www.xsane.org/download/xsane-${version}.tar.gz";
> -    sha256 = "0jrb918sfb9jw3vmrz0z7np4q55hgsqqffpixs0ir5nwcwzd50jp";
> +  src = fetchFromGitLab {
> +    owner = "frontend";
> +    group = "sane-project";
> +    repo = "xsane";
> +    rev = "0.999";

```suggestion
    repo = pname;
    rev = version;
```
