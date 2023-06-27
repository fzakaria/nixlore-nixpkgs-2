From: "Ch1keen" <Ch1keen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ronin: 2.0.1 -> 2.0.3
Date: Tue, 27 Jun 2023 01:49:07 +0000
Message-ID: <236278.c1608581580@nixpkgs.nixlore.dev>
In-Reply-To: <236278@nixpkgs.nixlore.dev>
References: <236278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236278#issuecomment-1608581580
X-GitHub-Login: Ch1keen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works when I patch a source code manually and build it's gem.

1. `yasm` can be built using `cmake`.

  ```bash
  mkdir build && cd build
  cmake ..
  make    # yasm binary in current directory
               # still not in $PATH as intended
  ```

2. Patch some code

  ```diff
  --- a/lib/ronin/code/asm/program.rb
+++ b/lib/ronin/code/asm/program.rb
@@ -465,6 +465,7 @@ module Ronin
           source.close

           YASM::Command.run(
+            command_path: '/home/ch1keen/project/yasm/cmake/yasm',
             file:          source.path,
             parser:        parser,
             target:        @arch,
  ```

3. Build a gem and test.

```bash
cd ronin-code-asm
gem build ronin-code-asm.gemspec
gem install ronin-code-asm-1.0.0.gem
```

```ruby
# This example came from a README of the repository.
require 'ronin/code/asm'

shellcode = Ronin::Code::ASM::Shellcode.new(arch: :x86) do
  xor   eax,  eax
  push  eax
  push  0x68732f2f
  push  0x6e69622f
  mov   ebx,  esp
  push  eax
  push  ebx
  mov   ecx,  esp
  xor   edx,  edx
  mov   al,   0xb
  int   0x80
end

p shellcode.assemble
# => "1\xC0Ph//shh/bin\x89\xDCPS\x89\xCC1\xD2\xB0\v\xCD\x80"
```
