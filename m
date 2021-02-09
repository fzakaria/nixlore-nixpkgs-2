From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv.x86_64-darwin fails on staging-next
Date: Tue, 09 Feb 2021 03:48:23 +0000
Message-ID: <112417.c775640144@nixpkgs.nixlore.dev>
In-Reply-To: <112417@nixpkgs.nixlore.dev>
References: <112417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112417#issuecomment-775640144
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a reference through ncurses, which includes the log line (from `nix log -f . ncurses`)

```
patching script interpreter paths in /nix/store/02i92p37znanj417a23jynq20lrlknjv-ncurses-6.2-dev
/nix/store/02i92p37znanj417a23jynq20lrlknjv-ncurses-6.2-dev/bin/ncursesw6-config: interpreter directive changed from "#!/nix/store/gqqv7d993qsys71l3q8cp8zajp4ys31n-bash-4.4-p23/bin/bash" to "/nix/store/2q831bygr0ddkjk4bgix42ym9ha1jpmm-bootstrap-stage0-clang/bin/bash"
```

It's unfortunate to have an ambiguity of multiple `bash` instances on the path, but as far as I can tell ncurses is doing the right thing and referring to `$SHELL`. `patch-shebangs.sh` has an [explicit case](https://github.com/NixOS/nixpkgs/blob/1e6c110bc49a2415374e72cd9ae2f6987d29ee23/pkgs/build-support/setup-hooks/patch-shebangs.sh#L89) to not rewrite interpreters that are already store paths, but tracing through this it looks like there's an off by one in parsing the `oldInterpreterLine`, introduced by ab4c35982269e8f1f15e07afa7fedf65c749f276.

Note the critical difference between the old way and the new way:
```
$ echo "hello world" | tail -c+3
llo world
$ str="hello world"; echo ${str:3}
lo world
```
