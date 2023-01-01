From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] urbit: 0.7.3 -> 1.15
Date: Sun, 01 Jan 2023 01:13:41 +0000
Message-ID: <208483.rc1059693880@nixpkgs.nixlore.dev>
In-Reply-To: <208483.patch.8d95edc2aaf0@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev> <208483.patch.8d95edc2aaf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483#discussion_r1059693880
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/urbit/ivory-header.nix b/pkgs/misc/urbit/ivory-header.nix
> @@ -0,0 +1,25 @@
> [...]
> +  installPhase = ''
> +    file=u3_Ivory.pill
> +
> +    header "writing $file"
> +
> +    mkdir -p $out/include
> +    cat $src > $file
> +    xxd -i $file > $out/include/ivory_impl.h

```suggestion
    mkdir -p $out/include
    xxd -i u3_Ivory.pill > $out/include/ivory_impl.h
```
Why not simplify this?
