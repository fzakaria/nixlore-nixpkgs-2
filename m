From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm-ce: 22.2.0 -> 22.3.0
Date: Thu, 27 Oct 2022 10:50:53 +0000
Message-ID: <198033.c1293344048@nixpkgs.nixlore.dev>
In-Reply-To: <198033@nixpkgs.nixlore.dev>
References: <198033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198033#issuecomment-1293344048
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is this breaking change:
> 
> > Reduced the GraalVM Native Image installable file size by around 80MB: the [LLVM backend](https://www.graalvm.org/22.3/reference-manual/native-image/LLVMBackend/) is now shipped as a separate native-image-llvm-backend component (no longer shipped by default with native-image).
> 
> However I don't think we are using the LLVM backend for anything packaged here in nixpkgs, so we can just ignore it.

Oh, I think I missed that.
It seems to me that it should be sufficient to add `native-image-llvm-backend-installable-ce` to the products in `default.nix`?
At least assuming that the new package doesn't have any additional dependencies.
