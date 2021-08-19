From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iTerm2: 3.4.0 -> 3.4.8
Date: Thu, 19 Aug 2021 17:57:54 +0000
Message-ID: <134283.rc692362168@nixpkgs.nixlore.dev>
In-Reply-To: <134283.rc689528015@nixpkgs.nixlore.dev>
References: <134283@nixpkgs.nixlore.dev> <134283.rc689528015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134283#discussion_r692362168
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/iterm2/default.nix b/pkgs/applications/terminal-emulators/iterm2/default.nix
> @@ -42,7 +48,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://www.iterm2.com/";
>      license = licenses.gpl2;
>      maintainers = with maintainers; [ tricktron ];
> -    platforms = platforms.darwin;
> +    platforms = [ "x86_64-darwin" ];

I reverted this line to:

```
platforms.darwin
```

and it built fine on my M1 machine. If we could leave this to include apple silicon that would be great!
