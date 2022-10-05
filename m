From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librist: init at v0.2.7
Date: Wed, 05 Oct 2022 12:44:12 +0000
Message-ID: <194518.rc987878353@nixpkgs.nixlore.dev>
In-Reply-To: <194518@nixpkgs.nixlore.dev>
References: <194518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194518#discussion_r987878353
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/librist/default.nix b/pkgs/os-specific/linux/librist/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "A library that can be used to easily add the RIST protocol to your application.";
> +    homepage = "https://code.videolan.org/rist/librist";
> +    license = with licenses; [ lgpl21Plus gpl2Plus ];
> +    maintainers = with maintainers; [ sebtm ];
> +    platforms = platforms.linux;

platforms.linux is too restrictive, I think `platforms.all` is fine until there's evidence to the contrary.

Also this should be in the `pkgs/development/libraries` directory, as this is not a linux specific library: https://nixos.org/manual/nixpkgs/stable/#sec-hierarchy

```suggestion
    platforms = platforms.all;
```
