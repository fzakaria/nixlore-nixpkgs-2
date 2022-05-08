From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bird-lg : add package and create service
Date: Sun, 08 May 2022 23:06:33 +0000
Message-ID: <153481.rc867553076@nixpkgs.nixlore.dev>
In-Reply-To: <153481.r965489167@nixpkgs.nixlore.dev>
References: <153481@nixpkgs.nixlore.dev> <153481.r965489167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153481#discussion_r867553076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/bird/bird-lg.nix b/pkgs/servers/bird/bird-lg.nix
> @@ -0,0 +1,49 @@
> [...]
> +    # No access to network during checkPhase => whois test fails
> +    # https://github.com/xddxdd/bird-lg-go/issues/46
> +    runTests = false;
> +  };
> +
> +  bird-lg-proxy = generic {
> +    mod = "proxy";
> +    vendorSha = "sha256-7LZeCY4xSxREsQ+Dc2XSpu2ZI8CLE0mz0yoThP7/OO4=";

```suggestion
    modRoot = "proxy";
    vendorSha256 = "sha256-7LZeCY4xSxREsQ+Dc2XSpu2ZI8CLE0mz0yoThP7/OO4=";
```
