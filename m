From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: fix GUI on darwin
Date: Sun, 15 Aug 2021 02:36:32 +0000
Message-ID: <133848.rc689018788@nixpkgs.nixlore.dev>
In-Reply-To: <133848.rc689010565@nixpkgs.nixlore.dev>
References: <133848@nixpkgs.nixlore.dev> <133848.rc689010565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133848#discussion_r689018788
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mkvtoolnix/default.nix b/pkgs/applications/video/mkvtoolnix/default.nix
> @@ -131,7 +136,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://mkvtoolnix.download/";
>      license = licenses.gpl2Only;
>      maintainers = with maintainers; [ codyopel rnhmjoj ];
> -    platforms = platforms.linux
> -      ++ optionals (!withGUI) platforms.darwin;
> +    platforms = platforms.linux ++ platforms.darwin;

I was wondering about that because I've seen packages using both forms and I don't know which one to use.

I will update the derivation.

For the record:

```
$ rg 'platforms\.linux \+\+ platforms\.darwin' | wc -l
     213
$ rg 'platforms\.darwin \+\+ platforms\.linux' | wc -l
       9
```
