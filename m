From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: babashka (GraalVM) have broken UTF-8 support
Date: Thu, 16 Nov 2023 07:50:48 +0000
Message-ID: <260161.c1813944780@nixpkgs.nixlore.dev>
In-Reply-To: <260161@nixpkgs.nixlore.dev>
References: <260161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260161#issuecomment-1813944780
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I know that folks can't reproduce this issue with `babashka` upstream, but I also can't reproduce it with GraalVM using Java, e.g.:
> 
> ```java
> // HelloWorld.java
> public class HelloWorld {
>   public static void main(String[] args) {
>     System.out.println("Hello World");
>     System.out.println("bépo àê");
>   }
> }
> ```
> 
> ```
> $ javac HelloWorld.java
> $ native-image -H:+UnlockExperimentalVMOptions -H:-CheckToolchain -H:+ReportExceptionStackTraces HelloWorld --verbose -march=compatibility
> $ ./helloworld | fgrep 'Hello World'
> $ ./helloworld | fgrep 'bépo àê' # works fine
> ```
> 
> A patch if anyone wants to test to be applied to `graalvm-ce`:
> 
> ```diff
> diff --git a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
> index d7396d5f2d5c..a2e5aa427322 100644
> --- a/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
> +++ b/pkgs/development/compilers/graalvm/community-edition/buildGraalvm.nix
> @@ -171,6 +171,7 @@ let
>          public class HelloWorld {
>            public static void main(String[] args) {
>              System.out.println("Hello World");
> +            System.out.println("bépo àê");
>            }
>          }
>        ''} > HelloWorld.java
> @@ -183,16 +184,19 @@ let
>        echo "Ahead-Of-Time compilation"
>        $out/bin/native-image -H:+UnlockExperimentalVMOptions -H:-CheckToolchain -H:+ReportExceptionStackTraces HelloWorld
>        ./helloworld | fgrep 'Hello World'
> +      ./helloworld | fgrep 'bépo àê'
>  
>        ${# --static is only available in Linux
>        lib.optionalString (stdenv.isLinux && !useMusl) ''
>          echo "Ahead-Of-Time compilation with -H:+StaticExecutableWithDynamicLibC"
>          $out/bin/native-image -H:+UnlockExperimentalVMOptions -H:+StaticExecutableWithDynamicLibC HelloWorld
>          ./helloworld | fgrep 'Hello World'
> +        ./helloworld | fgrep 'bépo àê'
>  
>          echo "Ahead-Of-Time compilation with --static"
>          $out/bin/native-image --static HelloWorld
>          ./helloworld | fgrep 'Hello World'
> +        ./helloworld | fgrep 'bépo àê'
>        ''}
>  
>        ${# --static is only available in Linux
> @@ -200,6 +204,7 @@ let
>          echo "Ahead-Of-Time compilation with --static and --libc=musl"
>          $out/bin/native-image --static HelloWorld --libc=musl
>          ./helloworld | fgrep 'Hello World'
> +        ./helloworld | fgrep 'bépo àê'
>        ''}
>  
>        runHook postInstallCheck
> ```
> 
> So, can anyone reproduce this issue with GraalVM Native Image itself? If not, the only thing I can think is that the issue here is the `babashka` GCC (i.e.: non-static) version (upstream compiles with `musl` by default). Or something else.

BTW, I cannot reproduce with GraalVM Native Image on helloworld java as well. Helloworld produced by GraalVM Native Image has correct unicode output.
