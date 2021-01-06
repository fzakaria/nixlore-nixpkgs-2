From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appgate-sdp: init at 5.1.2
Date: Wed, 06 Jan 2021 19:59:11 +0000
Message-ID: <108402.c755603876@nixpkgs.nixlore.dev>
In-Reply-To: <108402@nixpkgs.nixlore.dev>
References: <108402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108402#issuecomment-755603876
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse @SuperSandro2000 guys, please take another look into this PR.
what I've done here is:
* wrap binaries instead of manually adding systemd unit files
* use unit files from `.deb`
* iterate over files in loop and `substituteInPlace`
* set `rpath` for all `*.so` files
* `patchelf` required binaries
* cleaned up dependencies list (left only required packages)

the only concern I have is `substituteInPlace` for some files causes warnings - not sure if that's something anyone cares about?
example:
```
for file in file1 file2 file3; do
  substituteInPlace $file \
    --replace a $out/a \
    --replace b $out/b \
    --replace c $out/c \
    --replace d $out/d
done
```
if `file1` doesn't contain `a` and `file2` `b` I'll get 2 warnings stating the same. Otherwise I would have to expand the loop. What is the preferred way?
