From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] charliecloud: 0.12 -> 0.18
Date: Wed, 26 Aug 2020 11:35:58 +0000
Message-ID: <95888.rc477232821@nixpkgs.nixlore.dev>
In-Reply-To: <95888.rc476291750@nixpkgs.nixlore.dev>
References: <95888@nixpkgs.nixlore.dev> <95888.rc476291750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95888#discussion_r477232821
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/charliecloud/default.nix b/pkgs/applications/virtualization/charliecloud/default.nix
> @@ -1,35 +1,30 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "177rcf1klcxsp6x9cw75cmz3y2izgd1hvi1rb9vc6iz9qx1nmk3v";
> +    sha256 = "0x2kvp95ld0yii93z9i0k9sknfx7jkgy4rkw9l369fl7f73ghsiq";
>    };
>  
> -  buildInputs = [ python ];
> +  nativeBuildInputs = [ autoreconfHook ];
> +  propagatedBuildInputs = [ python3 docker ] ++ (with python3Packages; [ lark-parser requests ]);

Well, the `--with-python` with `pythonEnv` seems to work, as ch-grow does not complain anymore about missing libraries.
And regarding docker, I'm a bit surprised about the sudo thing, because I tested an image build and a run, and it works like a charm, maybe just because my login is in the docker group?

Test with Docker:

```
[bzizou@bart:~/tmp/examples]$  ~/git/nixpkgs/result/bin/ch-build -t hello .
building with: docker
Sending build context to Docker daemon  165.9kB
Step 1/3 : FROM debian:stretch
 ---> 2d337f242f07
Step 2/3 : ARG DEBIAN_FRONTEND=noninteractive
 ---> Using cache
 ---> e29f34e1dfdb
Step 3/3 : RUN apt-get update  && apt-get install -y --no-install-recommends apt-utils  && rm -rf /var/lib/apt/lists/*
 ---> Using cache
 ---> 5f6dae1fffc5
Successfully built 5f6dae1fffc5
Successfully tagged hello:latest

[bzizou@bart:~/tmp/examples]$ ~/git/nixpkgs/result/bin/ch-builder2tar hello /var/tmp
builder: docker
exporting
adding environment
compressing
-rw-r--r-- 1 bzizou users 44M Aug 26 13:28 /var/tmp/hello.tar.gz

[bzizou@bart:~/tmp/examples]$ ~/git/nixpkgs/result/bin/ch-tar2dir /var/tmp/hello.tar.gz /var/tmp
replacing existing image /var/tmp/hello
/var/tmp/hello unpacked ok

[bzizou@bart:~/tmp/examples]$ ~/git/nixpkgs/result/bin/ch-run /var/tmp/hello -- echo "I'm in a container"
I'm in a container
```

Test with ch-grow:

```
[bzizou@bart:~/tmp/examples]$  ~/git/nixpkgs/result/bin/ch-grow hello
growing: hello
  3 FROM debian:stretch 
manifest: downloading
layer 1/1: 419e7ae: downloading
layer 1/1: 419e7ae: listing
validating tarball members
resolving whiteouts
flattening image
[...]
```
