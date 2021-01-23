From: "lloeki" <lloeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for Apple Silicon (aarch64-darwin)
Date: Sat, 23 Jan 2021 10:26:25 +0000
Message-ID: <95903.c765901714@nixpkgs.nixlore.dev>
In-Reply-To: <95903@nixpkgs.nixlore.dev>
References: <95903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95903#issuecomment-765901714
X-GitHub-Login: lloeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been wondering about the triplet, notably the `aarch64` part. I'm not sure this has been discussed before (I've been crawling the threads but could don't find anything, so sorry if this has been settled already).

I did expect it to be `aarch64` initially but once I got my hand on a M1 machine I realised Apple builds stuff as `arm64`:

```
$ clang --version
Apple clang version 12.0.0 (clang-1200.0.32.28)
Target: arm64-apple-darwin20.2.0
Thread model: posix
InstalledDir: /Library/Developer/CommandLineTools/usr/bin
```

This has consequences where e.g gems get published as such:

```
$ /usr/bin/ruby -e 'puts RUBY_PLATFORM'    # Apple provided Ruby
universal.arm64e-darwin20
$ /usr/bin/ruby -e 'puts Gem::Platform.local'
universal-darwin-20                        # rubygems will look for that binary gem platform and try to find arm64e in the fat dylib
$ ruby -e 'puts RUBY_PLATFORM'             # hand-built by ruby-build
arm64-darwin20
$ ruby -e 'puts Gem::Platform.local'
arm64-darwin-20                            # rubygems will look for that binary gem platform and will load an arm64 dylib
```

The difference between arm64 and arm64e is [Pointer Authentication](https://developer.apple.com/documentation/security/preparing_your_app_to_work_with_pointer_authentication).

`arch(1)` mentions:

```
$ man arch

     The arch_name argument must be one of the currently supported architectures:

           i386     32-bit intel
           x86_64   64-bit intel
           x86_64h  64-bit intel (haswell)
           arm64    64-bit arm
           arm64e   64-bit arm (Apple Silicon)

     If the binary does not contain code for arch_name, the arch command may try to select a close match. If arm64 is
     specified and not found, arm64e will be tried next. If this happens, the order the architectures will be tried
     is not guaranteed.
```

Note: I've built a binary gem for Apple's Ruby and it ended up being arm64, which (apparently, not 100% sure) then prevented the arm64 dylib to be loaded by the arm64e binary. I've yet to find a way to build as arm64e from the CLI (The only documented way I found was through Xcode).

Anyone has more insights on that triplet?
