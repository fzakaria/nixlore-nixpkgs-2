From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: mark major version 12 through 16 as EOL
Date: Thu, 28 Apr 2022 23:05:58 +0000
Message-ID: <170827.rc861370512@nixpkgs.nixlore.dev>
In-Reply-To: <170827.patch.dacd54d3f713@nixpkgs.nixlore.dev>
References: <170827@nixpkgs.nixlore.dev> <170827.patch.dacd54d3f713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170827#discussion_r861370512
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/meta.nix b/pkgs/development/compilers/openjdk/meta.nix
> @@ -1,8 +1,11 @@
> [...]
>    homepage = "https://openjdk.java.net/";
>    license = licenses.gpl2Only;
>    description = "The open-source Java Development Kit";
>    maintainers = with maintainers; [ edwtjo asbachb ];
>    platforms = [ "i686-linux" "x86_64-linux" "aarch64-linux" "armv7l-linux" "armv6l-linux" ];
>    mainProgram = "java";
> +  knownVulnerabilities = optionals (builtins.elem (versions.major version) [ "12" "13" "14" "15" "16" ]) [
> +    "This OpenJDK version has reached it's end of life."

```suggestion
    "This OpenJDK version has reached its end of life."
```
