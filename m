From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signalbackup-tools: init at 20220107
Date: Tue, 14 Dec 2021 21:58:22 +0000
Message-ID: <150763.c994079968@nixpkgs.nixlore.dev>
In-Reply-To: <150763@nixpkgs.nixlore.dev>
References: <150763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150763#issuecomment-994079968
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Edit 2:** I've added a patch that's used when building on `x86_64-darwin` systems which modifies the code to use `utimes` rather than `utimensat` (since the latter only became available in the SDK for 10.13). Code now builds without issue.

---

**Edit:** I've updated the package to the latest version and rebased this PR on `master` (which now appears to have Clang 11 as the default compiler), but the build still fails on `x86_64-darwin`, with a different error:
```
signalbackup/setfiletimestamp.cc:41:11: error: use of undeclared identifier 'utimensat'
``` 
 
---

I've marked this package as broken on `x86_64-darwin` since I was not able to get it to build on that platform. This seems to be because the C++ compiler in `stdenv` is Clang 7, whereas it's Clang 11 for `aarch64-darwin`. The error I get is:
```
error: no matching function for call to 'bytesToHexString'
```

I tried changing some flags as suggested in the source's [readme](https://github.com/bepaald/signalbackup-tools#obtaining) to get in working with Clang 7, but didn't manage to get it working.

I also tried using Clang 11 (and 8 and 10) for the `x86_64-darwin` build. 

With Clang 8 I got the same error as well as a couple more including:
```
error: call to unavailable function 'any_cast': introduced in macOS 10.14
```

With Clang 10 and 11, I got this error:
```
error: '~directory_iterator' is unavailable: introduced in macOS 10.15
```

I'm not particularly well versed in C++ development and how `stdenv` differs between `x86_64-darwin` and `aarch64-darwin`, so I called it quits there since I wasn't sure what else to do/try.

Since I personally use a Mac with Apple Silicon and a NixOS system, I don't particularly mind that it doesn't build on Intel Macs. I'd of course prefer if folks on Intel Macs could also make use of this package, so I'd be happy to update this PR to get it working on `x86_64-darwin`, but I'll need help from someone who knows what they are doing.
