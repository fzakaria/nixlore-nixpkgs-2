From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: basename of writeFile does not equal passed name
Date: Tue, 28 Dec 2021 11:24:48 +0000
Message-ID: <147769.c1002036068@nixpkgs.nixlore.dev>
In-Reply-To: <147769@nixpkgs.nixlore.dev>
References: <147769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147769#issuecomment-1002036068
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion, `"${writeTextDir name}/${name}"` is a simple enough solution for your case :smile:
In my sense writing a special function `writeTextDirReturnText`  for that special case would be overkill. Also changing the default behavior of `writeText` would be a breaking change too big to be feasible.
Two workarounds for your specific issue:
```
runCommand "test" {} ''
  cp ${writeTextDir "foo.bar" ""}/foo.bar .
  mkdir -p $out
  mv foo.bar $out/
''
```

```
runCommand "test" {} ''
  cp ${writeText "foo.bar" ""} foo.bar
  mkdir -p $out
  mv foo.bar $out/
''
```
