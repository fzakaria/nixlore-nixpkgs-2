From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsigrokdecode: unpin python dependency
Date: Thu, 27 Oct 2022 04:55:16 +0000
Message-ID: <197960.rc1006402020@nixpkgs.nixlore.dev>
In-Reply-To: <197960.patch.1a24e79270db@nixpkgs.nixlore.dev>
References: <197960@nixpkgs.nixlore.dev> <197960.patch.1a24e79270db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197960#discussion_r1006402020
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/libsigrokdecode/default.nix b/pkgs/development/tools/libsigrokdecode/default.nix
> @@ -9,7 +9,11 @@ stdenv.mkDerivation rec {
>      sha256 = "1h1zi1kpsgf6j2z8j8hjpv1q7n49i3fhqjn8i178rka3cym18265";
>    };
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  postPatch = lib.optional (python3.pythonAtLeast "3.8") ''

lib.optional -> lib.optionalString.
