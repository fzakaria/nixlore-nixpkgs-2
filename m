From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages.clangUseLLVM cannot find libunwind.so
Date: Sun, 16 Jun 2024 12:57:47 +0000
Message-ID: <201591.c2171578642@nixpkgs.nixlore.dev>
In-Reply-To: <201591@nixpkgs.nixlore.dev>
References: <201591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201591#issuecomment-2171578642
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey folks, I believe this was fixed in 555c7d1ba153b738356518ab1cfce4342582c3e5 as @SharzyL was suggesting. At least, I cannot reproduce here on my x86_64-linux. Prior to that commit I get the error you report building a `test.c`, after that commit, using clang to build something works.

You can test a specific nixpkgs commit using this command, which reports an error (or doesn't show libunwind) if there is an issue.

```
$ nix eval --json nixpkgs/555c7d1ba153b738356518ab1cfce4342582c3e5#llvmPackages_17.clangUseLLVM.nixSupport.cc-ldflags
["-L/nix/store/w3fpiryzpl7gdfskr754c5gkk3sm8qki-libunwind-17.0.6/lib"]
```

I think this can be closed, or at least it needs more information about what is being tested precisely (nixpkgs commit in particular).
