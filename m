From: "zoranbosnjak" <zoranbosnjak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to build behind SSL proxy
Date: Tue, 15 Nov 2022 11:48:10 +0000
Message-ID: <201189.c1315197896@nixpkgs.nixlore.dev>
In-Reply-To: <201189@nixpkgs.nixlore.dev>
References: <201189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201189#issuecomment-1315197896
X-GitHub-Login: zoranbosnjak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still does not see the cert file...

```
$ nix-build hello.nix 
/nix/store/sm1ksdlp0zlkxw5kb1nynrfws1k5d1yx-test

$ nix-build myhello.nix
these 2 derivations will be built:
  /nix/store/61r3xfdmh7zzxk73bvqfgf0jfw273n6h-hello-fab5dca.drv
  /nix/store/60n1a4l3asissyccracihi1bx5dllf1s-test.drv
building '/nix/store/61r3xfdmh7zzxk73bvqfgf0jfw273n6h-hello-fab5dca.drv'...
exporting https://git.savannah.gnu.org/git/hello.git (rev fab5dca74c099b1663dce30d9e11c2d83ecf3078) into /nix/store/5x5qhmxly7vnpr5ldc0q3wz5z3f9h3q5-hello-fab5dca
Initialized empty Git repository in /nix/store/5x5qhmxly7vnpr5ldc0q3wz5z3f9h3q5-hello-fab5dca/.git/
fatal: unable to access 'https://git.savannah.gnu.org/git/hello.git/': error setting certificate file: /nix/store/sm1ksdlp0zlkxw5kb1nynrfws1k5d1yx-test/certificates.crt
fatal: unable to access 'https://git.savannah.gnu.org/git/hello.git/': error setting certificate file: /nix/store/sm1ksdlp0zlkxw5kb1nynrfws1k5d1yx-test/certificates.crt
fatal: unable to access 'https://git.savannah.gnu.org/git/hello.git/': error setting certificate file: /nix/store/sm1ksdlp0zlkxw5kb1nynrfws1k5d1yx-test/certificates.crt
Unable to checkout fab5dca74c099b1663dce30d9e11c2d83ecf3078 from https://git.savannah.gnu.org/git/hello.git.
error: builder for '/nix/store/61r3xfdmh7zzxk73bvqfgf0jfw273n6h-hello-fab5dca.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/60n1a4l3asissyccracihi1bx5dllf1s-test.drv' failed to build
```
... but the file is there
```
$ ls /nix/store/sm1ksdlp0zlkxw5kb1nynrfws1k5d1yx-test/certificates.crt
/nix/store/sm1ksdlp0zlkxw5kb1nynrfws1k5d1yx-test/certificates.crt
```

Another problem is that a `myhello.nix` is now polluted with `hello.nix` cert file, which would be a problem in the environment without SSL proxy. Is there a way to override a `fetchGit` or something else, such that `myhello.nix` remains independent of the proxy/non-proxy setting?
