From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: 1.16.4 -> 1.17.0
Date: Fri, 17 Dec 2021 14:44:52 +0000
Message-ID: <151076.c996776007@nixpkgs.nixlore.dev>
In-Reply-To: <151076@nixpkgs.nixlore.dev>
References: <151076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151076#issuecomment-996776007
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builds fine, one minor problem is a useless lib gets copied out of target into $out

```
bash-5.1$ find ./target -name libswc_common.so
./target/x86_64-unknown-linux-gnu/release-tmp/libswc_common.so
./target/x86_64-unknown-linux-gnu/release/libswc_common.so
```

This might fix it. might be more elegant ways to do this

```
 preInstall = ''
    find ./target -name libswc_common.so -print0 | xargs -0 rm
  '';
```
