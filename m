From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_jetbrains.jdk:_openjdk11_(11.0.13-b1751.25)_?= =?utf-8?q?=E2=86=92_openjdk17_(17.0.3-b469.37)?=
Date: Wed, 10 Aug 2022 01:40:45 +0000
Message-ID: <183763.rc941933600@nixpkgs.nixlore.dev>
In-Reply-To: <183763.rc940931508@nixpkgs.nixlore.dev>
References: <183763@nixpkgs.nixlore.dev> <183763.rc940931508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183763#discussion_r941933600
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
> @@ -1,16 +1,20 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "JetBrains";
>      repo = "JetBrainsRuntime";
>      rev = "jb${version}";
> -    sha256 = "sha256-TPNYZUkAoiZfp7Ci3fslKnRNGY1lnyIhXYUt6J31lwI=";
> +    hash = "sha256-WKgNo4eFOCl0tN6LhBsgxzbD355Wc50WBk1mXwmEuag=";
>    };

Hash mismatch due to case insensitive + case preserving filesystems like darwin's and windows' would only happen if there were multiple files only differing in case, like a `Config` file and a `config` file. Might be worth double checking this isn't an issue. If you have access to a macOS machine you can do that by creating two volumes, a case insensitive one and a case sensitive one, and then diffing the extracted github tarball. On linux you can find ways of doing that on SO, like https://stackoverflow.com/questions/2109056/how-to-find-duplicate-files-with-same-name-but-in-different-case-that-exist-in-s for example.
