From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bird-lg : add package and create service
Date: Sun, 08 May 2022 23:04:23 +0000
Message-ID: <153481.rc867552875@nixpkgs.nixlore.dev>
In-Reply-To: <153481.r965489167@nixpkgs.nixlore.dev>
References: <153481@nixpkgs.nixlore.dev> <153481.r965489167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153481#discussion_r867552875
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bird/bird-lg.nix b/pkgs/servers/bird/bird-lg.nix
> @@ -0,0 +1,49 @@
> [...]
> +    };
> +
> +  bird-lg-frontend = generic {
> +    mod = "frontend";
> +    vendorSha = "sha256-WKuVGiSV5LZrJ8/672TRN6tZNQxdCktHV6nx0ZxCP4A=";
> +    # No access to network during checkPhase => whois test fails
> +    # https://github.com/xddxdd/bird-lg-go/issues/46
> +    runTests = false;

Can we disable only the whois tests?

```suggestion
    # No access to network during checkPhase => whois test fails
    # https://github.com/xddxdd/bird-lg-go/issues/46
    doCheck = false;
```
