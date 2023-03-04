From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_multiple-outputs.sh:_silence_'rmdir:_failed_to_?= =?utf-8?q?remove_..._Directory_n=E2=80=A6?=
Date: Sat, 04 Mar 2023 12:52:34 +0000
Message-ID: <219182.c1454730095@nixpkgs.nixlore.dev>
In-Reply-To: <219182@nixpkgs.nixlore.dev>
References: <219182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219182#issuecomment-1454730095
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
index 44579209c68..d0ce2cf8ff5 100644
--- a/pkgs/build-support/setup-hooks/multiple-outputs.sh
+++ b/pkgs/build-support/setup-hooks/multiple-outputs.sh
@@ -137,12 +137,15 @@ moveToOutput() {
             fi
 
             # remove empty directories, printing iff at least one gets removed
+            set -x
+            echo HERE
             local srcParent="$(readlink -m "$srcPath/..")"
             if [ -n "$(find "$srcParent" -maxdepth 0 -type d -empty 2>/dev/null)" ]; then
                 echo "Removing empty $srcParent/ and (possibly) its parents"
                 rmdir -p --ignore-fail-on-non-empty "$srcParent" \
                     2> /dev/null || true # doesn't ignore failure for some reason
             fi
+            set +x
         done
     done
 }

```

```
zlib> Moving /nix/store/rsqz2zva6iy1li4l2wj8y2j82d9bns1v-zlib-1.2.13/lib/libz.a to /nix/store/v694zc38b9j6lrjhljkb5bdr6swdn934-zlib-1.2.13-st
atic/lib/libz.a
zlib> ++++ echo HERE
zlib> HERE
zlib> +++++ readlink -m /nix/store/rsqz2zva6iy1li4l2wj8y2j82d9bns1v-zlib-1.2.13/lib/libz.a/..
xz> checking for sys/types.h... yes
zlib> ++++ local srcParent=/nix/store/rsqz2zva6iy1li4l2wj8y2j82d9bns1v-zlib-1.2.13/lib
zlib> +++++ find /nix/store/rsqz2zva6iy1li4l2wj8y2j82d9bns1v-zlib-1.2.13/lib -maxdepth 0 -type d -empty
zlib> ++++ '[' -n '' ']'
zlib> ++++ set +x
```

```
perl> Moving /nix/store/q80sghqakkc0xyl5vc86yndhyyfyf32n-perl-5.36.0/share/man to /nix/store/kjayzxg4x1g9xljiym349kn0b5xxzkyb-perl-5.36.0-man
/share/man
perl> ++ echo HERE
perl> HERE
perl> +++ readlink -m /nix/store/q80sghqakkc0xyl5vc86yndhyyfyf32n-perl-5.36.0/share/man/..
perl> ++ local srcParent=/nix/store/q80sghqakkc0xyl5vc86yndhyyfyf32n-perl-5.36.0/share
perl> +++ find /nix/store/q80sghqakkc0xyl5vc86yndhyyfyf32n-perl-5.36.0/share -maxdepth 0 -type d -empty
perl> ++ '[' -n /nix/store/q80sghqakkc0xyl5vc86yndhyyfyf32n-perl-5.36.0/share ']'
perl> ++ echo 'Removing empty /nix/store/q80sghqakkc0xyl5vc86yndhyyfyf32n-perl-5.36.0/share/ and (possibly) its parents'
perl> Removing empty /nix/store/q80sghqakkc0xyl5vc86yndhyyfyf32n-perl-5.36.0/share/ and (possibly) its parents
perl> ++ rmdir -p --ignore-fail-on-non-empty /nix/store/q80sghqakkc0xyl5vc86yndhyyfyf32n-perl-5.36.0/share
perl> ++ set +x
perl> Moving /nix/store/kjayzxg4x1g9xljiym349kn0b5xxzkyb-perl-5.36.0-man/share/man/man3 to /nix/store/ipk8hnrhqia8c9552pgasa8ls41fvlhk-perl-5
.36.0-devdoc/share/man/man3
perl> ++ echo HERE
perl> HERE
perl> +++ readlink -m /nix/store/kjayzxg4x1g9xljiym349kn0b5xxzkyb-perl-5.36.0-man/share/man/man3/..
perl> ++ local srcParent=/nix/store/kjayzxg4x1g9xljiym349kn0b5xxzkyb-perl-5.36.0-man/share/man
perl> +++ find /nix/store/kjayzxg4x1g9xljiym349kn0b5xxzkyb-perl-5.36.0-man/share/man -maxdepth 0 -type d -empty
perl> ++ '[' -n '' ']'
perl> ++ set +x
```

works
