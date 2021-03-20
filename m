From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane-backends: 1.0.30 -> 1.0.32
Date: Sat, 20 Mar 2021 21:52:19 +0000
Message-ID: <113707.rc598164295@nixpkgs.nixlore.dev>
In-Reply-To: <113707.patch.c20cd1834f67@nixpkgs.nixlore.dev>
References: <113707@nixpkgs.nixlore.dev> <113707.patch.c20cd1834f67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113707#discussion_r598164295
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/sane/backends/default.nix b/pkgs/applications/graphics/sane/backends/default.nix
> @@ -1,10 +1,101 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "sane-backends";
> +  version = "1.0.32";
>  
>    src = fetchurl {
> -    url = "https://gitlab.com/sane-project/backends/uploads/c3dd60c9e054b5dee1e7b01a7edc98b0/sane-backends-${version}.tar.gz";
> -    sha256 = "18vryaycps3zpjzxh0wjgg8nv2f4pdvcfxxmdfj28qbzqjlrcp9z";
> +    url = "https://gitlab.com/sane-project/backends/uploads/104f09c07d35519cc8e72e604f11643f/sane-backends-1.0.32.tar.gz";

Nit: maybe add a comment explaining that the link at https://gitlab.com/sane-project/backends/-/releases that doesn't have a hash in the URL doesn't have all that is needed to build from source? this may avoid work by further people who would wonder whether a link that depends on version only exists :)

(I ran `diff <(tar tf backends-1.0.32.tar.gz | sed 's_^[^/]*/__' | sort) <(tar tf sane-backends-1.0.32.tar.gz | sed 's_^[^/]*/__' | sort)` and only then saw that it's missing the configure file and stuff like that, ideally with a comment that says something around this idea it'd help the next person avoid doing the same)
