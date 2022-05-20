From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger: separate python output
Date: Fri, 20 May 2022 10:29:36 +0000
Message-ID: <173694.rc877994649@nixpkgs.nixlore.dev>
In-Reply-To: <173694.patch.ef8d5637f4a9@nixpkgs.nixlore.dev>
References: <173694@nixpkgs.nixlore.dev> <173694.patch.ef8d5637f4a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173694#discussion_r877994649
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger/default.nix b/pkgs/applications/office/ledger/default.nix
> @@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
>    # however, that would write to a different nixstore path, pass our own sitePackages location
>    prePatch = lib.optionalString usePython ''
>      substituteInPlace src/CMakeLists.txt \
> -      --replace 'DESTINATION ''${Python_SITEARCH}' 'DESTINATION "${python3.sitePackages}"'
> +      --replace 'DESTINATION ''${Python_SITEARCH}' 'DESTINATION "${placeholder "py"}/lib/${python3.libPrefix}/site-packages"'

${python3.sitePackages}
