From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cargoLock.lockFile is broken
Date: Sat, 31 Jul 2021 01:46:08 +0000
Message-ID: <132056.c890274166@nixpkgs.nixlore.dev>
In-Reply-To: <132056@nixpkgs.nixlore.dev>
References: <132056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132056#issuecomment-890274166
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
+postPatch = ''
+  cp ${./Cargo.lock} Cargo.lock
+'';
```
fixes the issue. I think it is the intended behavior since `cargoLock.lockFile` and `Cargo.lock` in `src` can be different, also `Cargo.lock` doesn't have to be under root folder since you can specify path to `Cargo.lock` with `--manifest-path` flag
