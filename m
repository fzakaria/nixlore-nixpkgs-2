From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: diffoscope
Date: Sun, 16 Apr 2023 13:56:13 +0000
Message-ID: <226357.c1510388042@nixpkgs.nixlore.dev>
In-Reply-To: <226357@nixpkgs.nixlore.dev>
References: <226357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226357#issuecomment-1510388042
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this one, but I cannot find any changes in the androidenv directory related to this new problem. It certainly occurred because of changes in the dependency packages. As your log also shows

```
auto-patchelf: 2 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by emulator
error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by emulator-check
```

`emulator` and `emulator-check` need `libgcc_s.so`, which apparently it doesn't exist anymore! Interesting thing is that locally I completely ignored the `patchInstructions` phase in `build-tools.nix` and `emulator.nix`, which supposed to be responsible to call `auto-patchelf`, but it still occur, so currently I don't understand in which line in the androidenv directory this happens! I'll report more if I found anything new.
