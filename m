From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_10: rewrite
Date: Mon, 16 Nov 2020 17:05:10 +0000
Message-ID: <103783.c728195085@nixpkgs.nixlore.dev>
In-Reply-To: <103783@nixpkgs.nixlore.dev>
References: <103783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103783#issuecomment-728195085
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>+  makeFlags =
>+    let
>+      arch = stdenv.lib.head (stdenv.lib.splitString "-" stdenv.system);
>+      march = { x86_64 = stdenv.hostPlatform.platform.gcc.arch or "x86-64"; i686 = "pentium4"; }.${arch}
>+              or (throw "unsupported architecture: ${arch}");
>+      # Julia requires Pentium 4 (SSE2) or better
>+      cpuTarget = { x86_64 = "x86-64"; i686 = "pentium4"; }.${arch}
>+                  or (throw "unsupported architecture: ${arch}");
>
>I think you are right. But IDK what to put here, reading: https://github.com/JuliaLang/julia/tree/v1.0.4#architecture-customization .

I would put the same as in 1.5, then see whether ofborg complains…
