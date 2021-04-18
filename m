From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ostree: fix TLS errors
Date: Sun, 18 Apr 2021 13:30:52 +0000
Message-ID: <119661.c821992038@nixpkgs.nixlore.dev>
In-Reply-To: <119661@nixpkgs.nixlore.dev>
References: <119661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119661#issuecomment-821992038
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks good

```sh
~ $ nix build nixpkgs/b2a189a8618fc1ba61593016fe5699b38971b89f#ostree
~ $ mkdir foo
~ $ cd foo
foo $ ../result/bin/ostree --repo=. init --mode=bare-user-only
foo $ ../result/bin/ostree --repo=. remote add flathub https://dl.flathub.org/repo --set=gpg-verify=false
foo $ ../result/bin/ostree --repo=. pull flathub runtime/org.freedesktop.Platform.GL.default/x86_64/20.08
1 delta parts, 20 loose fetched; 93077 KiB transferred in 7 seconds; 261.0 MB content written
foo $
```
