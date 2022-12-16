From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xe-guest-utilities: 6.2.0 -> 7.30.0
Date: Fri, 16 Dec 2022 04:51:40 +0000
Message-ID: <206286.rc1050369798@nixpkgs.nixlore.dev>
In-Reply-To: <206286.patch.716356859c9f@nixpkgs.nixlore.dev>
References: <206286@nixpkgs.nixlore.dev> <206286.patch.716356859c9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206286#discussion_r1050369798
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/xe-guest-utilities/default.nix b/pkgs/tools/virtualization/xe-guest-utilities/default.nix
> @@ -1,82 +1,39 @@
> [...]
> +  meta = {
> +    description = "XenServer guest utilities";
> +    homepage = "https://github.com/xenserver/xe-guest-utilities";
> +    license = lib.licenses.bsd2;
> +    maintainers = with lib.maintainers; [ ];
> +    platforms = lib.platforms.linux;
> +  };
> +}

Since we are already rewriting the whole file, we might as well format it a little bit

> XenServer guest utilities for unix-like operating systems

might be able to change platforms to `unix` as well

```suggestion
  meta = with lib; {
    description = "XenServer guest utilities";
    homepage = "https://github.com/xenserver/xe-guest-utilities";
    license = licenses.bsd2;
    maintainers = with maintainers; [ ];
    platforms = platforms.linux;
  };
}
```
