From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu: init at 2024.03
Date: Fri, 09 Feb 2024 00:28:28 +0000
Message-ID: <244062.rc1483735104@nixpkgs.nixlore.dev>
In-Reply-To: <244062.rc1483674748@nixpkgs.nixlore.dev>
References: <244062@nixpkgs.nixlore.dev> <244062.rc1483674748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244062#discussion_r1483735104
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bambu-unwrapped/package.nix b/pkgs/by-name/ba/bambu-unwrapped/package.nix
> @@ -0,0 +1,237 @@
> [...]
> +  passedClangVersions = (builtins.map (llvmPackages: llvmPackages.clang.version) clangFrontends);
> +  duplicateClangVersion = lib.lists.findFirst (clangVersion: (builtins.length (builtins.filter (otherClangVersion: (lib.versions.major clangVersion) == (lib.versions.major otherClangVersion)) passedClangVersions)) > 1) false passedClangVersions;
> +  passedGccVersions = (builtins.map (gcc: gcc.version) gccFrontends);
> +  duplicateGccVersion = lib.lists.findFirst (gccVersion: (builtins.length (builtins.filter (otherGccVersion: (lib.versions.major gccVersion) == (lib.versions.major otherGccVersion)) passedGccVersions)) > 1) false passedGccVersions;
> +in
> +assert lib.assertMsg (duplicateClangVersion == false) "Multiple clang frontends with the same major version (${lib.versions.major duplicateClangVersion}) are not supported by bambu. You passed packages with the following versions: ${builtins.concatStringsSep " " (builtins.filter (clangVersion: (lib.versions.major clangVersion) == (lib.versions.major duplicateClangVersion)) passedClangVersions)}";
> +
> +assert lib.assertMsg (duplicateGccVersion == false) "Multiple gcc frontends with the same major version (${lib.versions.major duplicateGccVersion}) are not supported by bambu. You passed packages with the following versions: ${builtins.concatStringsSep " " (builtins.filter (gccVersion: (lib.versions.major gccVersion) == (lib.versions.major duplicateGccVersion)) passedGccVersions)}";

The code seems a lot cleaner with null instead of false. Until now I have only used nixpkgs-hammering for checking, do you know of any other good static analysis tools for nix?
