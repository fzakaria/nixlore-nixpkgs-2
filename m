From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hplip: hardcode ppdc path to fix #44230 and add -n to gzip to improve reproducibility
Date: Wed, 30 Jun 2021 23:03:50 +0000
Message-ID: <128812.rc661864981@nixpkgs.nixlore.dev>
In-Reply-To: <128812.patch.1422563f5468@nixpkgs.nixlore.dev>
References: <128812@nixpkgs.nixlore.dev> <128812.patch.1422563f5468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128812#discussion_r661864981
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/hplip/default.nix b/pkgs/misc/drivers/hplip/default.nix
> @@ -102,6 +102,11 @@ python3Packages.buildPythonApplication {
>    ];
>  
>    prePatch = ''
> +    # issue 44230
> +    substituteInPlace ./createPPD.sh \

```suggestion
    substituteInPlace createPPD.sh \
```
