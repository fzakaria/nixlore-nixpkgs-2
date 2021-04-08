From: "ribose-jeffreylau" <ribose-jeffreylau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rnp: init at 0.15.1
Date: Thu, 08 Apr 2021 04:18:11 +0000
Message-ID: <118744.rc609277403@nixpkgs.nixlore.dev>
In-Reply-To: <118744.rc609081364@nixpkgs.nixlore.dev>
References: <118744@nixpkgs.nixlore.dev> <118744.rc609081364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118744#discussion_r609277403
X-GitHub-Login: ribose-jeffreylau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rnp/default.nix b/pkgs/tools/security/rnp/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +
> +  buildInputs = [ zlib bzip2 json_c botan2 ];
> +
> +  cmakeFlags = [
> +    "-DCMAKE_INSTALL_PREFIX=${placeholder "out"}"
> +    "-DBUILD_SHARED_LIBS=on"
> +    "-DBUILD_TESTING=off"

Running tests would involve fetching various things like `googletest` from the Internet, so it's not as straightforward as we'd like.
