From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juce: init at 7.0.7
Date: Fri, 08 Sep 2023 23:27:35 +0000
Message-ID: <253561.rc1320421964@nixpkgs.nixlore.dev>
In-Reply-To: <253561.rc1320196980@nixpkgs.nixlore.dev>
References: <253561@nixpkgs.nixlore.dev> <253561.rc1320196980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253561#discussion_r1320421964
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/juce/default.nix b/pkgs/development/misc/juce/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    pcre # libpcre2.pc
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/JUCE-${finalAttrs.version}/* $out/bin
> +    rmdir $out/bin/JUCE-${finalAttrs.version}
> +    rm -rf $out/include
> +    rm -rf $out/lib

https://github.com/NixOS/nixpkgs/pull/253561#issuecomment-1709883872
https://github.com/NixOS/nixpkgs/pull/253561#pullrequestreview-1613376032

I'm indifferent on it if it's useful. 

I had thought that the $out/lib directory may be where some exposed library headers were as the [original issue pointed out](https://github.com/NixOS/nixpkgs/issues/252737#issuecomment-1709671359) however i never got docs back when i asked about it
