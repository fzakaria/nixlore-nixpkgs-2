From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang++ --print-file-name is no longer functional
Date: Sun, 05 Feb 2023 02:10:25 +0000
Message-ID: <214651.c1416901926@nixpkgs.nixlore.dev>
In-Reply-To: <214651@nixpkgs.nixlore.dev>
References: <214651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214651#issuecomment-1416901926
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, the commit that breaks it is:
```console
commit e4957a85c9db87ed5124310dfbb5f4c9886c1b75
Merge: 7f299adbdd1 66bb8338fc1
Author: Vladimír Čunát <v@cunat.cz>
Date:   Tue Jan 31 09:42:28 2023 +0100

    Merge #211923: staging-next 2023-01-21
```
```console
[red@blimpofevil:~/projects/nixpkgs]$ git checkout 7f299adbdd1cb798a3639350c8cba6bdeab7ab53
Previous HEAD position was e4957a85c9d Merge #211923: staging-next 2023-01-21
HEAD is now at 7f299adbdd1 Merge pull request #213689 from r-ryantm/auto-update/azure-storage-azcopy

[red@blimpofevil:~/projects/nixpkgs]$ nix-shell -I nixpkgs=. -p clang_11

[nix-shell:~/projects/nixpkgs]$ clang++ --print-file-name='libstdc++.a'
/nix/store/z1yw9cw97bcdfmxz5wk7j1bycw42r1mw-gcc-11.3.0/lib64/gcc/x86_64-unknown-linux-gnu/11.3.0/../../../../lib64/libstdc++.a
[nix-shell:~/projects/nixpkgs]$ git checkout e4957a85c9db87ed5124310dfbb5f4c9886c1b75
Previous HEAD position was 7f299adbdd1 Merge pull request #213689 from r-ryantm/auto-update/azure-storage-azcopy
HEAD is now at e4957a85c9d Merge #211923: staging-next 2023-01-21

[nix-shell:~/projects/nixpkgs]$ 
exit

[red@blimpofevil:~/projects/nixpkgs]$ nix-shell -I nixpkgs=. -p clang_11

[nix-shell:~/projects/nixpkgs]$ clang++ --print-file-name='libstdc++.a'
libstdc++.a
```
