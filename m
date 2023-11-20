From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libation: init at 11.1.0
Date: Mon, 20 Nov 2023 22:14:59 +0000
Message-ID: <252999.rc1399816280@nixpkgs.nixlore.dev>
In-Reply-To: <252999.rc1399741110@nixpkgs.nixlore.dev>
References: <252999@nixpkgs.nixlore.dev> <252999.rc1399741110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252999#discussion_r1399816280
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libation/package.nix b/pkgs/by-name/li/libation/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +  # wrap manually, because we need lower case excutables
> +  dontDotnetFixup = true;
> +
> +  preFixup = ''
> +    # remove binaries for other platform, like upstream does
> +    pushd $out/lib/${pname}
> +    rm -f *.x86.dll *.x64.dll

I don't know what I can do about those files...
Could you send me the remaining files, that should be removed (that are not dotnet .dll files (those are different from normal windows dlls and are needed for all platforms))

About the -f, it looked like one of the possible library endings didn't actually appear (maybe arm64.so, i dont remember exactly)
But that may not be the case when building on other systems and I only have access to x64 linux. That's why -f is there: dont error if it doesnt exist
