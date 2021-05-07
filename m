From: "dxu-anduril" <dxu-anduril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: impossible to link (ld / clang) liboping on macOS Big Sur 11 Beta
Date: Fri, 07 May 2021 21:36:12 +0000
Message-ID: <91748.c834796591@nixpkgs.nixlore.dev>
In-Reply-To: <91748@nixpkgs.nixlore.dev>
References: <91748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91748#issuecomment-834796591
X-GitHub-Login: dxu-anduril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I'm on the latest stable Nix version and am still getting this error when running this simple test:
```nix-shell -p clang

[nix-shell:~]$ which clang
/nix/store/gn29d9r2j9hxvynl68skkbdngcad9fbb-clang-wrapper-7.1.0/bin/clang

[nix-shell:~]$ vim test.c

[nix-shell:~]$ echo 'int main () { return 0; }' >test.c

[nix-shell:~]$ cat test.c 
int main () { return 0; }

[nix-shell:~]$ clang test.c 
ld: file not found: /usr/lib/system/libcache.dylib for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)```
