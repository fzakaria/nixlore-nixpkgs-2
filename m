From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_jetbrains.jdk:_openjdk11_(11.0.13-b1751.25)_?= =?utf-8?q?=E2=86=92_openjdk17_(17.0.3-b469.37)?=
Date: Wed, 10 Aug 2022 02:49:33 +0000
Message-ID: <183763.rc941959833@nixpkgs.nixlore.dev>
In-Reply-To: <183763.rc940931508@nixpkgs.nixlore.dev>
References: <183763@nixpkgs.nixlore.dev> <183763.rc940931508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183763#discussion_r941959833
X-GitHub-Login: thefloweringash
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

Looks like there are two identical files called `DrawTest.java` at nearly identical paths.

```
❯ curl -fsSL https://github.com/JetBrains/JetBrainsRuntime/archive/jb17.0.3-b469.32.tar.gz \
  | tar tz \
  | sort -f | uniq -D -i
JetBrainsRuntime-jb17.0.3-b469.32/test/jdk/jb/java/awt/font/
JetBrainsRuntime-jb17.0.3-b469.32/test/jdk/jb/java/awt/Font/
JetBrainsRuntime-jb17.0.3-b469.32/test/jdk/jb/java/awt/font/TextLayout/
JetBrainsRuntime-jb17.0.3-b469.32/test/jdk/jb/java/awt/Font/TextLayout/
JetBrainsRuntime-jb17.0.3-b469.32/test/jdk/jb/java/awt/font/TextLayout/DrawTest.java
JetBrainsRuntime-jb17.0.3-b469.32/test/jdk/jb/java/awt/Font/TextLayout/DrawTest.java
```
