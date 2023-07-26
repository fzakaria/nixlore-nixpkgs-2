From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] animdl: init at 1.7.27
Date: Wed, 26 Jul 2023 14:18:57 +0000
Message-ID: <240329.rc1275031951@nixpkgs.nixlore.dev>
In-Reply-To: <240329.rc1274404005@nixpkgs.nixlore.dev>
References: <240329@nixpkgs.nixlore.dev> <240329.rc1274404005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240329#discussion_r1275031951
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/animdl/default.nix b/pkgs/applications/video/animdl/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +      --replace 'comtypes = "~=1.1.11"' ' '
> +  '';
> +
> +  meta = with lib; {
> +    description = "A highly efficient, powerful and fast anime scraper";
> +    homepage = "https://github.com/justfoolingaround/animdl";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ PassiveLemon ];

Done. I do have the packages imported locally and it can use animdl without issues though I have to do it a little differently. In my local deriv, I use something like
 ```
let
  anchor-kr = python3Packages.callPackage ../anchor-kr { };
  anitopy = python3Packages.callPackage ../anitopy { };
in
```
to get it to work. I'm not sure how this would work in the nixpkgs repo though. The output of OfBorg is the same as what it would be on my system if i don't include the let in for the 2 packages. I have those 2 python packages in the package list in nixpkgs and in the animdl deriv in the repository.
