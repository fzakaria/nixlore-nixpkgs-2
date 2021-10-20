From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: graalvm-ce: `native-image --static --libc=musl` doesn't work
Date: Wed, 20 Oct 2021 18:07:07 +0000
Message-ID: <142392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142392
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Usage of `--static` flag without `--libc=musl` [is not documented by upstream](https://www.graalvm.org/reference-manual/native-image/StaticImages/), and it is known in the Clojure community that its usage causes issues. This is because without `--libc=musl` the binaries are statically linked with `glibc`, and `glibc` [strongly discourages statically linking.](https://sourceware.org/glibc/wiki/FAQ#Even_statically_linked_programs_need_some_shared_libraries_which_is_not_acceptable_for_me.__What_can_I_do.3F)

I tried to create a GraalVM derivation compatible with `musl`. The result is here: https://github.com/thiagokokada/graalvm-nix. However, this can't be upstreamed since it brokes all compilations with `glibc` (including dynamically linked programs as used in nixpkgs).

The major issue is that, to make compilation work, [we symbolic link all libraries to the GraalVM closure](https://github.com/NixOS/nixpkgs/blob/8abb6e72c91ef08847dca4f1f35d0e76d1b7c338/pkgs/development/compilers/graalvm/community-edition/mkGraal.nix#L120-L125). This approach works fine for when we have only one lib C, however if we have two separate lib C we will have name conflicts and either we will have a compilation with glibc symbols on musl libraries or vice-versa.

So, what are the options? One approach I can think is extend the wrapper from `native-image` binary to conditionally include either `glibc` or `musl` depending on the context (e.g.: if the `--libc=musl` flag is passed or not). We can do this using the `native-image -H:CLibraryPath` flag, as below:

https://github.com/NixOS/nixpkgs/blob/e7b3740842a3f82c9235d0dc48867653d2a73c96/pkgs/development/interpreters/clojure/babashka.nix#L26

For this to work we also need to remove the symbolic links to glibc library, otherwise this can conflict with musl libraries. This should also fix this [issue](https://github.com/NixOS/nixpkgs/issues/140544#issuecomment-934211482). However, this looks like a very ugly solution, and I am open for better ones.

### Steps To Reproduce
Steps to reproduce the behavior:

0. `nix-shell -p graalvm11-ce musl.dev`. Keep in mind after #142243, it expects `musl-gcc` binary as `x86_64-linux-musl-gcc`. You can create a symbolic link and add it to your `PATH`
1. Create a file `HelloWorld.java` with contents:
    ```java
    public class HelloWorld {
      public static void main(String[] args) {
        System.out.println("Hello World");
      }
    }
    ```
2. `javac HelloWorld.java`
3. `native-image --no-server --libc=musl --static HelloWorld`
4. `./helloworld` (segfaults)

### Expected behavior
It should compile and run successfully.

### Screenshots
N/A

### Additional context
Add any other context about the problem here.

### Notify maintainers

@ericdallo @hlolli @babariviere @glittershark @bennyandresen

### Metadata
Please run `-` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.71, NixOS, 21.05.20211015.83667ff (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20211006_53e4794`
 - nixpkgs: `/nix/store/pq6lkx0i52lqbyvnhiwzar7mmc907vcf-source`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: graalvm11-ce
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142392
