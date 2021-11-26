From: "spease" <spease@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfp: init at 0.5.5
Date: Fri, 26 Nov 2021 23:51:38 +0000
Message-ID: <142772.rc757719201@nixpkgs.nixlore.dev>
In-Reply-To: <142772.rc757713093@nixpkgs.nixlore.dev>
References: <142772@nixpkgs.nixlore.dev> <142772.rc757713093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142772#discussion_r757719201
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zfp/default.nix b/pkgs/tools/compression/zfp/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    ++ lib.optional enablePython "-DBUILD_ZFPY=ON"
> +    ++ ([ "-DBUILD_UTILITIES=${if enableUtilities then "ON" else "OFF"}" ]);
> +
> +  preCheck = lib.optional targetPlatform.isDarwin ''
> +    export DYLD_LIBRARY_PATH="$out/lib:$DYLD_LIBRARY_PATH"
> +  '';
> +
> +  doCheck = true;

I changed it and checked, but it didn't run the tests. Per the 21.05 manual:

"Controls whether the check phase is executed. By default it is skipped, but if doCheck is set to true, the check phase is usually executed. Thus you should set

doCheck = true;

in the derivation to enable checks. The exception is cross compilation. Cross compiled builds never run tests, no matter how doCheck is set, as the newly-built program won’t run on the platform used to build it. "

However I am fine following whatever the appropriate convention is - true or not.
