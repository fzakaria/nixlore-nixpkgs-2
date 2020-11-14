From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idris2: repl fails to start
Date: Sat, 14 Nov 2020 19:53:57 +0000
Message-ID: <103557.c727257279@nixpkgs.nixlore.dev>
In-Reply-To: <103557@nixpkgs.nixlore.dev>
References: <103557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103557#issuecomment-727257279
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. Yeah it looks like something is interacting with what you have in your env. The string `idris2_readBufferData` should show up twice; seems like pasting messed it up; sorry about that.

The big hammer would be to use strace: 
```
$ nix-shell -p idris2
[nix-shell:~]$ strace idris2 2>&1 | grep ^openat
```

And then look for which files and directories it's trying to access to find the supporting shared library. For me it looks like this:
```
openat(AT_FDCWD, "/nix/store/l8rj4sn0xjhz9jysxjc65ch0y6yfpqaj-idris2-0.2.1/bin/idris2", O_RDONLY) = 3
[...]
openat(AT_FDCWD, "/nix/store/l8rj4sn0xjhz9jysxjc65ch0y6yfpqaj-idris2-0.2.1/bin/.idris2-wrapped", O_RDONLY) = 3
openat(AT_FDCWD, "/nix/store/l8rj4sn0xjhz9jysxjc65ch0y6yfpqaj-idris2-0.2.1/idris2-0.2.1/lib/libidris2_support.so", O_RDONLY|O_CLOEXEC) = 4
``` 

Compare that with the `--pure` version that seems to work for you:
```
$ nix-shel --pure -p idris2
[nix-shell:~]$ strace idris2 2>&1 | grep ^openat
```

Do you have chez or scheme installed in your env?

Another thing you could try is to check which scheme is used:
```
[nix-shell:~]$ head $(which -a .idris2-wrapped)
#!/nix/store/0maz8kkzxs2z52d4h22rj1j2bavccwx1-chez-scheme-9.5.4/bin/scheme --script
chez()$>,P�30���������Z����0���������p�`���lp�f��lZb��
```

There might be a difference for your scheme in the two cases (for pure and non-pure). (You can ignore the jibberisch; only the path after #!  is interesting).


Another thing you could check is to look at some of the environment variables.

```
$ nix-shell --pure -p idris2 --run export > pure-export.log
$ nix-shell -p idris2 --run export > non-pure-export.log
```

and then compare the two outputs. Especially interesting would be differences in `CHEZ`, anything that starts with `IDRIS2_`, or `LD_LIBRARY_PATH`
