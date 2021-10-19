From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Tue, 19 Oct 2021 14:17:34 +0000
Message-ID: <124556.rc731917143@nixpkgs.nixlore.dev>
In-Reply-To: <124556.rc731839190@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.rc731839190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r731917143
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper.sh b/pkgs/build-support/setup-hooks/make-binary-wrapper.sh
> @@ -1,3 +1,12 @@
> +# Assert that FILE exists and is executable
> +#
> +# assertExecutable FILE
> +assertExecutable() {
> +    local file="$1"
> +    [[ -f "$file" && -x "$file" ]] || \

> Is there a reason we might want to disallow wrapping symlinks?

I don't think so, unless we wish that symlinks will be followed, i.e:
```diff
diff --git i/pkgs/build-support/setup-hooks/make-binary-wrapper.sh w/pkgs/build-support/setup-hooks/make-binary-wrapper.sh
index bb9b5f453d1..c6fc00f1813 100644
--- i/pkgs/build-support/setup-hooks/make-binary-wrapper.sh
+++ w/pkgs/build-support/setup-hooks/make-binary-wrapper.sh
@@ -124,7 +124,7 @@ makeCWrapper() {
     # shellcheck disable=SC2086
     [ -z "$flagsBefore" ] || main="$main"${main:+$'\n'}$(addFlags $flagsBefore)$'\n'$'\n'
     main="$main    argv[0] = \"${argv0:-${executable}}\";"$'\n'
-    main="$main    return execv(\"${executable}\", argv);"$'\n'
+    main="$main    return execv(\"$(readlink ${executable})\", argv);"$'\n'
 
     printf '%s\n' "#include <unistd.h>"
     printf '%s\n' "#include <stdlib.h>"
```
