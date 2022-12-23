From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Preemptive fix for removal of configure in Verdi and related projects.
Date: Fri, 23 Dec 2022 20:20:40 +0000
Message-ID: <207460.rc1056634445@nixpkgs.nixlore.dev>
In-Reply-To: <207460.patch.f061c452a62b@nixpkgs.nixlore.dev>
References: <207460@nixpkgs.nixlore.dev> <207460.patch.f061c452a62b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207460#discussion_r1056634445
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/Cheerios/default.nix b/pkgs/development/coq-modules/Cheerios/default.nix
> @@ -9,5 +9,9 @@ with lib; mkCoqDerivation {
>    release."20200201".sha256 = "1h55s6lk47bk0lv5ralh81z55h799jbl9mhizmqwqzy57y8wqgs1";
>  
>    propagatedBuildInputs = [ StructTact ];
> -  preConfigure = "patchShebangs ./configure";
> +  preConfigure = ''
> +    if [ -f ./configure ]; then
> +      patchShebangs ./configure";

```suggestion
      patchShebangs ./configure
```

Same below
