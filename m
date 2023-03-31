From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.importCargoLock: add support for git dependencies that use workspace inheritance
Date: Fri, 31 Mar 2023 13:41:15 +0000
Message-ID: <217232.c1491944418@nixpkgs.nixlore.dev>
In-Reply-To: <217232@nixpkgs.nixlore.dev>
References: <217232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217232#issuecomment-1491944418
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fix only applies to `importCargoLock`, the fix for `fetchCargoTarball` will come with the rust 1.68 update, which will not be backported to 22.11

```patch
-             cargoSha256 = "sha256-BkSVd08QksOvyIRO1bVpiOnWf440r+dLR1A3UiND7IM=";
+             cargoLock = {
+               lockFile = ./Cargo.lock;
+               allowBuiltinFetchGit = true;
+             };
```
