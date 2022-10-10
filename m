From: "BattleCh1cken" <BattleCh1cken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arduino-language-server: init at 0.7.1
Date: Mon, 10 Oct 2022 01:35:36 +0000
Message-ID: <194520.rc990873627@nixpkgs.nixlore.dev>
In-Reply-To: <194520.rc990873480@nixpkgs.nixlore.dev>
References: <194520@nixpkgs.nixlore.dev> <194520.rc990873480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194520#discussion_r990873627
X-GitHub-Login: BattleCh1cken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/arduino/arduino-language-server/default.nix b/pkgs/development/embedded/arduino/arduino-language-server/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +      "-w"
> +      "-X github.com/arduino/arduino-language-server/version.versionString=${version}"
> +      "-X github.com/arduino/arduino-language-server/version.commit=unknown"
> +    ] ++ lib.optionals stdenv.isLinux [ "-extldflags '-static'" ];
> +
> +    meta = with lib; {
> +      inherit (src.meta) homepage;
> +      description = "Arduino from the command line";

Oops. I reused the expression from the cli. Sorry for the oversight. I'll make sure the rest of the metadata makes sense as well.
