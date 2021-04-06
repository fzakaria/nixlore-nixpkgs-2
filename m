From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: toybox: fetchTarball uses toybox's tar implementation and fails
Date: Tue, 06 Apr 2021 11:47:05 +0000
Message-ID: <118651.c814055639@nixpkgs.nixlore.dev>
In-Reply-To: <118651@nixpkgs.nixlore.dev>
References: <118651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118651#issuecomment-814055639
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is acutally a bug in Nix (only in 2.3, not in 2.4) and should be migrated.  From the Nix source:
```cpp
            // FIXME: this requires GNU tar for decompression.
            runProgram("tar", true, {"xf", store->toRealPath(storePath), "-C", tmpDir, "--strip-components", "1"});
```
https://github.com/NixOS/nix/blob/2.3.10/src/libstore/download.cc#L913-L914
