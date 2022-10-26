From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualglLib: 2.6.5 -> 3.0.2
Date: Wed, 26 Oct 2022 19:54:12 +0000
Message-ID: <195608.rc1006127466@nixpkgs.nixlore.dev>
In-Reply-To: <195608.patch.8c8e4f10a6ed@nixpkgs.nixlore.dev>
References: <195608@nixpkgs.nixlore.dev> <195608.patch.8c8e4f10a6ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195608#discussion_r1006127466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/virtualgl/lib.nix b/pkgs/tools/X11/virtualgl/lib.nix
> @@ -6,13 +6,20 @@
> [...]
> +    sha256 = "sha256-OIEbwAQ71yOuHIzM+iaK7QkUJrKg6sXpGuFQOUPjM2w=";
>    };
>  
> +  postPatch = ''
> +    # the unit tests take significant hacks to build and can't run anyway due to the lack
> +    # of a 3D X server in the build sandbox. so we just chop out their build instructions.
> +    head -n $(grep -n 'UNIT TESTS' server/CMakeLists.txt | cut -d : -f 1) server/CMakeLists.txt > server/CMakeLists2.txt
> +    mv server/CMakeLists2.txt server/CMakeLists.txt

```suggestion
    head -n $(grep -n 'UNIT TESTS' server/CMakeLists.txt | cut -d : -f 1) server/CMakeLists.txt | sponge server/CMakeLists.txt
```
