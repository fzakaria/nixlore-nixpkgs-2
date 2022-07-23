From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] midi-trigger: init at 0.0.4
Date: Sat, 23 Jul 2022 20:04:46 +0000
Message-ID: <182015.rc928160098@nixpkgs.nixlore.dev>
In-Reply-To: <182015.rc926374902@nixpkgs.nixlore.dev>
References: <182015@nixpkgs.nixlore.dev> <182015.rc926374902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182015#discussion_r928160098
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/midi-trigger/default.nix b/pkgs/applications/audio/midi-trigger/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "sha256-tMnN8mTd6Bm46ZIDy0JPSVe77xCZws2XwQLQexDWPgU=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ lv2 ];
> +
> +  makeFlags = [
> +    "CXX=${if stdenv.isDarwin then "clang" else "gcc"}"

I think `CXX` was a mistake I made, it should be `CC` since it’s a C project.
