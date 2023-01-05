From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vivado: init at 2017.2
Date: Thu, 05 Jan 2023 03:27:44 +0000
Message-ID: <93436.rc1062080973@nixpkgs.nixlore.dev>
In-Reply-To: <93436.rc1037721794@nixpkgs.nixlore.dev>
References: <93436@nixpkgs.nixlore.dev> <93436.rc1037721794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93436#discussion_r1062080973
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/vivado/default.nix b/pkgs/applications/science/electronics/vivado/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +
> +    # wrapProgram on its own will not work because of the way the Vivado script runs ./launch
> +    # Therefore, we need Even More Patches...
> +    sed -i -- 's|`basename "\$0"`|vivado|g' $out/opt/Vivado/2017.2/bin/.vivado-wrapped
> +    sed -i -- 's|`basename "\$0"`|xsdk|g' $out/opt/SDK/2017.2/bin/.xsdk-wrapped
> +  '';
> +
> +  libPath = lib.makeLibraryPath [

I get an error when I try to run vivado after doing this: `application-specific initialization failed: couldn't load file "librdi_commontasks.so": libtinfo.so.5: cannot open shared object file: No such file or directory`. It works if I keep it out of the let though.
