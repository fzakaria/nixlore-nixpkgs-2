From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qt6.qtwebengine (darwin)
Date: Wed, 02 Aug 2023 06:24:13 +0000
Message-ID: <244151.c1661571830@nixpkgs.nixlore.dev>
In-Reply-To: <244151@nixpkgs.nixlore.dev>
References: <244151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244151#issuecomment-1661571830
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could this be related to #239331? I attempted a test with reverting [e0d2053](https://github.com/NixOS/nixpkgs/commit/e0d2053b87da7184b60256bae136c4c54a53a3d9) and letting the rebuild run overnight but failed on an unrelated glib build error.

From inspection of the change in #239331, I don't think so? The error message in this issue is:

```
/nix/store/ffp3jwvc57s22fx1vx00nwh8ca6spw6k-clang-wrapper-14.0.6/bin/clang++: line 254: /nix/store/1zlrx7k71szs08cfl9cpjlwpw2lzy5fz-clang-14.0.6/bin/clang++: Argument list too long
```

However, the changes in #239331 only change the variable expansion used to test for the presence of a string with `=~`, which works fine without invoking an external process:

```
$ FOO=( {00000..140000} )

$ /run/current-system/sw/bin/echo "${FOO[@]}" > /dev/null
bash: /run/current-system/sw/bin/echo: Argument list too long


$ [[ " ${FOO[*]} " =~ " 010000 " ]] && echo true || echo false
true
```

Also, looking at the reported issue, it's failing on quite a short argument list, it's only 14k bytes long, though it does look truncated.
