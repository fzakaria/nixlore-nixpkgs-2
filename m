From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openmpi: build fails on aarch64-darwin
Date: Tue, 22 Jun 2021 01:23:56 +0000
Message-ID: <127608.c865451388@nixpkgs.nixlore.dev>
In-Reply-To: <127608@nixpkgs.nixlore.dev>
References: <127608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127608#issuecomment-865451388
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reproduce:
```sh
nix-shell -p gfortran
cat <<EOF > foo.f90
program fsize
   external size
   CHARACTER :: x(2)
   call size(x(1),x(2))
end program
EOF
gfortran   foo.f90 foo.o -o foo
```
I wonder if the gcc maintainers can offer any insight? @synthetica, @vcunat, @ericson2314
