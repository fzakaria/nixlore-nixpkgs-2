From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] puredata: upgrade to 0.54-0 and enable darwin
Date: Fri, 13 Oct 2023 23:30:54 +0000
Message-ID: <230569.rc1358956752@nixpkgs.nixlore.dev>
In-Reply-To: <230569.patch.6e8611a7bc9f@nixpkgs.nixlore.dev>
References: <230569@nixpkgs.nixlore.dev> <230569.patch.6e8611a7bc9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230569#discussion_r1358956752
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pd-plugins/gem/default.nix b/pkgs/applications/audio/pd-plugins/gem/default.nix
> @@ -39,11 +41,11 @@ stdenv.mkDerivation rec {
> [...]
> +  meta = with lib; {
>      description = "Graphics Environment for Multimedia";
>      homepage = "http://puredata.info/downloads/gem";
> -    license = lib.licenses.gpl2Plus;
> -    maintainers = [ lib.maintainers.raboof ];
> -    platforms = lib.platforms.linux;
> +    license = licenses.gpl2Plus;
> +    maintainers = [ maintainers.raboof maintainers.carlthome ];

```suggestion
    maintainers = with maintainers; [ raboof carlthome ];
```
