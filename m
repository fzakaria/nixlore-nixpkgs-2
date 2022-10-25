From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add support for gnuradio on darwin
Date: Tue, 25 Oct 2022 19:22:29 +0000
Message-ID: <197639.rc1004880973@nixpkgs.nixlore.dev>
In-Reply-To: <197639.patch.d33f9be4c708@nixpkgs.nixlore.dev>
References: <197639@nixpkgs.nixlore.dev> <197639.patch.d33f9be4c708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197639#discussion_r1004880973
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libad9361/default.nix b/pkgs/development/libraries/libad9361/default.nix
> @@ -15,11 +15,19 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ libiio ];
>  
> +  postPatch = ''
> +    # Fix iio include path on darwin

This comment suggests these paths need patch only on darwin, if so, (1) why? (2) Did you report this upstream? or perhaps tried to fix it in their cmake files? (3) I'd also expect this to be an optional attribute only if `stdenv.isDarwin`.
