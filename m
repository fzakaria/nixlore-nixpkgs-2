From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Fix wrapper arguments escaping
Date: Thu, 12 May 2022 18:15:30 +0000
Message-ID: <171836.rc871679804@nixpkgs.nixlore.dev>
In-Reply-To: <171836.patch.78f3ef31e7f2@nixpkgs.nixlore.dev>
References: <171836@nixpkgs.nixlore.dev> <171836.patch.78f3ef31e7f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171836#discussion_r871679804
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/blocks-gaps.nix b/pkgs/applications/window-managers/i3/blocks-gaps.nix
> @@ -29,16 +29,26 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ makeWrapper ];
>  
>    postFixup = ''
> +    ${optionalString (elem "bandwidth" scripts) ''

```suggestion
  postFixup = optionalString (elem "bandwidth" scripts) ''
```
