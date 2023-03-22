From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elfutils: 0.188 -> 0.189 breaks cgo golang builds
Date: Wed, 22 Mar 2023 14:17:42 +0000
Message-ID: <222528.c1479647364@nixpkgs.nixlore.dev>
In-Reply-To: <222528@nixpkgs.nixlore.dev>
References: <222528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222528#issuecomment-1479647364
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another hint: `pkg-config: exec: "pkg-config": executable file not found in $PATH` is a good hint you might not have provided all the inputs.

I think if you add `pkg-config` you'll have a better chance to succeed. To run an equivalent of your command I had to pull in a bit more. `--pure` flag might be more useful. It lacks `libseccomp.a` (expected for non-static `stdenv`):

```
$ nix-shell --pure -p elfutils zlib zlib.static libbpf_1 libapparmor libselinux glibc.static glibc go pkg-config libseccomp  --run 'make clean all'
...
/nix/store/nn5yylmx7yr8rzlclhxhq6xx2s6mz7l5-go-1.20.2/share/go/pkg/tool/linux_amd64/link: running gcc failed: exit status 1
/nix/store/nydwzhllkq0a21dny69zdjczh6v275lb-binutils-2.40/bin/ld: cannot find -lseccomp: No such file or directory
```

I suggest writing a `default.nix` to avoid leaking random details
