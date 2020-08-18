From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.sopel: 7.0.5 -> 7.0.6
Date: Tue, 18 Aug 2020 18:14:38 +0000
Message-ID: <95689.rc472390081@nixpkgs.nixlore.dev>
In-Reply-To: <95689.patch.9c767bc4720a@nixpkgs.nixlore.dev>
References: <95689@nixpkgs.nixlore.dev> <95689.patch.9c767bc4720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95689#discussion_r472390081
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geoip2/default.nix b/pkgs/development/python-modules/geoip2/default.nix
> @@ -1,24 +1,29 @@
> [...]
> +    sha256 = "06q9r5sdmncj4yaxrdf0mls05jb5n6pwhf8j8r74825cks4mvysa";
>    };
>  
> -  propagatedBuildInputs = [ requests maxminddb ]
> -    ++ lib.optionals isPy27 [ ipaddress ];
> +  patchPhase = ''
> +    substituteInPlace requirements.txt --replace "requests>=2.24.0" "requests>=2.23.0"
> +  '';

```suggestion
  postPatch= ''
    substituteInPlace requirements.txt --replace "requests>=2.24.0" "requests"
  '';
```
Personal preference is not to lock versions here at all. The tests should fail if it doesn't work with that version.
