From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signalbackup-tools: init at 20220107
Date: Tue, 18 Jan 2022 18:42:35 +0000
Message-ID: <150763.rc787049274@nixpkgs.nixlore.dev>
In-Reply-To: <150763.rc786836132@nixpkgs.nixlore.dev>
References: <150763@nixpkgs.nixlore.dev> <150763.rc786836132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150763#discussion_r787049274
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix b/pkgs/applications/networking/instant-messengers/signalbackup-tools/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  # Remove when Apple SDK is >= 10.13
> +  patches = lib.optional (stdenv.system == "x86_64-darwin") ./apple-sdk-missing-utimensat.patch;
> +
> +  buildInputs = [ openssl sqlite ];
> +  buildFlags = ''
> +    -Wall -Wextra -Wshadow -Wold-style-cast -Woverloaded-virtual -pedantic -std=c++2a -O3 -march=native
> +  '';

Done.
