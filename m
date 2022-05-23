From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box64: init at 0.1.8
Date: Mon, 23 May 2022 06:12:15 +0000
Message-ID: <173987.rc879056387@nixpkgs.nixlore.dev>
In-Reply-To: <173987.rc879054810@nixpkgs.nixlore.dev>
References: <173987@nixpkgs.nixlore.dev> <173987.rc879054810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173987#discussion_r879056387
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/box64/default.nix b/pkgs/applications/emulators/box64/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    python3
> +  ];
> +
> +  cmakeFlags = [
> +    "-DNOGIT=1"
> +    "-DCMAKE_BUILD_TYPE=Release"

or will our setuphook override the default of the package?
EDIT:
I just tested it and it seems our setuphook overrides the default set by the package. So the flag got removed
