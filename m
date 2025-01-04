From: "chivay" <chivay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Enable PIE by default
Date: Sat, 04 Jan 2025 18:50:09 +0000
Message-ID: <252310.c2571381652@nixpkgs.nixlore.dev>
In-Reply-To: <252310@nixpkgs.nixlore.dev>
References: <252310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252310#issuecomment-2571381652
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With this change, some builds using clang log `clang++: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]` per file compiled. I am not really sure why. Maybe the build already specifies `-pie` so our second `-pie` gets ignored?

I could be wrong but it seems that it might be happening when building shared libraries. 
```
$ clang -shared -pie /dev/null
clang: warning: argument unused during compilation: '-pie' [-Wunused-command-line-argument]
```

It is a bit ugly but won't break anything. Ideally,  hardening scripts should drop this flag when `-shared` is passed to the compiler
