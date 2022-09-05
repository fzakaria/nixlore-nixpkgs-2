From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_jetbrains.jdk:_openjdk11_(11.0.13-b1751.25)_?= =?utf-8?q?=E2=86=92_openjdk17_(17.0.3-b469.37)?=
Date: Mon, 05 Sep 2022 01:10:33 +0000
Message-ID: <183763.rc962401951@nixpkgs.nixlore.dev>
In-Reply-To: <183763.patch.420b83db3541@nixpkgs.nixlore.dev>
References: <183763@nixpkgs.nixlore.dev> <183763.patch.420b83db3541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183763#discussion_r962401951
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
> @@ -1,16 +1,24 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "JetBrains";
>      repo = "JetBrainsRuntime";
>      rev = "jb${version}";
> -    sha256 = "sha256-TPNYZUkAoiZfp7Ci3fslKnRNGY1lnyIhXYUt6J31lwI=";
> +    hash =
> +     # Upstream issue: https://github.com/JetBrains/JetBrainsRuntime/issues/163
> +     if stdenv.isDarwin then "sha256-ExRvjs53rIuhUx4oCgAqu1Av3CNAgmE1ZlN0srEh3XM="

Do we know if this is deterministic? I can't find any reference to whether git handles case conflicts in a deterministic way or not.
