From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warpd: init at 1.2.2
Date: Thu, 09 Jun 2022 20:00:37 +0000
Message-ID: <171304.rc893905563@nixpkgs.nixlore.dev>
In-Reply-To: <171304.patch.62188e8b0fb7@nixpkgs.nixlore.dev>
References: <171304@nixpkgs.nixlore.dev> <171304.patch.62188e8b0fb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171304#discussion_r893905563
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/warpd/default.nix b/pkgs/applications/accessibility/warpd/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    install -m755 bin/warpd $out/bin/
> +  '';
> +
> +  meta = with lib; {
> +    description = "A modal keyboard-driven virtual pointer";
> +    homepage = "https://github.com/rvaiya/warpd";
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ renesat ];

If you don't want to try to fix it on darwin please set the following:

```suggestion
    maintainers = with maintainers; [ renesat ];
    platforms = platforms.unix;
    # fatal error: 'ApplicationServices/ApplicationServices.h' file not found
    broken = stdenv.isDarwin;
```
