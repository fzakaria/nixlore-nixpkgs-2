From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Fix wrapper arguments escaping
Date: Thu, 12 May 2022 18:16:53 +0000
Message-ID: <171836.rc871680842@nixpkgs.nixlore.dev>
In-Reply-To: <171836.patch.407a02d056cc@nixpkgs.nixlore.dev>
References: <171836@nixpkgs.nixlore.dev> <171836.patch.407a02d056cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171836#discussion_r871680842
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/navidrome/default.nix b/pkgs/servers/misc/navidrome/default.nix
> @@ -33,8 +33,10 @@ stdenv.mkDerivation rec {
>    '';
>  
>    postFixup = ''
> +    ${optionalString ffmpegSupport ''
>      wrapProgram $out/bin/navidrome \
> -      --prefix PATH : ${makeBinPath (optional ffmpegSupport ffmpeg)}
> +      --prefix PATH : ${makeBinPath [ ffmpeg ]}
> +    ''}

```suggestion
```
