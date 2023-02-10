From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Fri, 10 Feb 2023 22:09:41 +0000
Message-ID: <211615.rc1103302358@nixpkgs.nixlore.dev>
In-Reply-To: <211615.patch.a8739a127360@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.patch.a8739a127360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1103302358
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/libppd.nix b/pkgs/misc/cups/libppd.nix
> @@ -0,0 +1,81 @@
> [...]
> +    in with lib; {
> +      description = "Legacy support library for PPD files";
> +      inherit homepage;
> +      changelog = "${homepage}/releases/tag/${version}";
> +      license = licenses.asl20;
> +      maintainers = with maintainers; [ tmarkus ];
> +      platforms = platforms.unix;
> +    };

```suggestion
  meta = with lib; rec {
    description = "Legacy support library for PPD files";
    homepage = "https://github.com/OpenPrinting/libppd";
    changelog = "${homepage}/releases/tag/${version}";
    license = licenses.asl20;
    maintainers = with maintainers; [ tmarkus ];
    platforms = platforms.unix;
  };
```
we can make this a little simpler by just using rec which is fine here or alternatively just copy the string.
