From: "bradzacher" <bradzacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NodeJS + Linux - IPC via webpack thread-loader is incorrectly received
Date: Sat, 15 Jul 2023 04:13:02 +0000
Message-ID: <243374.c1636654324@nixpkgs.nixlore.dev>
In-Reply-To: <243374@nixpkgs.nixlore.dev>
References: <243374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243374#issuecomment-1636654324
X-GitHub-Login: bradzacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Investigating my local install of node 18:

```
$ node -e 'console.log(process.version, process.versions.uv)'
v18.16.1 1.44.2
```

So that is probably why the non-nix version works - because it's using 1.44.2; whereas the nix version for 18.16.1 uses libuv 1.45.0.

It was only a minor version bump - so nothing should have broken?
