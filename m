From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: fix static build
Date: Thu, 25 Nov 2021 23:42:22 +0000
Message-ID: <147429.rc757159463@nixpkgs.nixlore.dev>
In-Reply-To: <147429.patch.9a57309c8283@nixpkgs.nixlore.dev>
References: <147429@nixpkgs.nixlore.dev> <147429.patch.9a57309c8283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147429#discussion_r757159463
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
> @@ -50,7 +60,8 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" "lib" "doc" "man" ];
>  
> -  nativeBuildInputs = [
> +  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isStatic

Given that you changed the patching to am files, these will need to be unconditional.
