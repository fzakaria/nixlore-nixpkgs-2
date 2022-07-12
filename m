From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvmPackages_12.stdenv is missing -lc++abi on darwin
Date: Tue, 12 Jul 2022 17:31:00 +0000
Message-ID: <181252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181252
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`llvmPackages_12.stdenv` and `llvmPackages_13.stdenv` don't work on darwin. This makes it harder to use C++20 on darwin.

### Steps To Reproduce
```nix
with import <nixpkgs> {};
  
llvmPackages_12.stdenv.mkDerivation {
  name = "test";
  input = builtins.toFile "test.cc" ''
  #include <iostream>

  int main() {
    std::cerr << "Hello, Nix!" << std::endl;
    return 0;
  }
  '';
  buildCommand = ''
    cp $input test.cc
    c++ test.cc -lc++abi # works
    ./a.out
    c++ test.cc # doesn't work
    ./a.out
  '';
}
```
### Expected behavior

Should see:
```
Hello, Nix!
Hello, Nix!
```
### Error
```console
Undefined symbols for architecture x86_64:
  "operator delete(void*)", referenced from:
      std::__1::ostreambuf_iterator<char, std::__1::char_traits<char> > std::__1::__pad_and_output<char, std::__1::char_traits<char> >(std::__1::ostreambuf_iterator<char, std::__1::char_traits<char> >, char const*, char const*, char const*, std::__1::ios_base&, char) in test-08e701.o
  "operator new(unsigned long)", referenced from:
      std::__1::ostreambuf_iterator<char, std::__1::char_traits<char> > std::__1::__pad_and_output<char, std::__1::char_traits<char> >(std::__1::ostreambuf_iterator<char, std::__1::char_traits<char> >, char const*, char const*, char const*, std::__1::ios_base&, char) in test-08e701.o
  "___cxa_begin_catch", referenced from:
      std::__1::basic_ostream<char, std::__1::char_traits<char> >& std::__1::__put_character_sequence<char, std::__1::char_traits<char> >(std::__1::basic_ostream<char, std::__1::char_traits<char> >&, char const*, unsigned long) in test-08e701.o
      ___clang_call_terminate in test-08e701.o
  "___cxa_end_catch", referenced from:
      std::__1::basic_ostream<char, std::__1::char_traits<char> >& std::__1::__put_character_sequence<char, std::__1::char_traits<char> >(std::__1::basic_ostream<char, std::__1::char_traits<char> >&, char const*, unsigned long) in test-08e701.o
  "___gxx_personality_v0", referenced from:
      _main in test-08e701.o
      std::__1::basic_ostream<char, std::__1::char_traits<char> >& std::__1::__put_character_sequence<char, std::__1::char_traits<char> >(std::__1::basic_ostream<char, std::__1::char_traits<char> >&, char const*, unsigned long) in test-08e701.o
      std::__1::ostreambuf_iterator<char, std::__1::char_traits<char> > std::__1::__pad_and_output<char, std::__1::char_traits<char> >(std::__1::ostreambuf_iterator<char, std::__1::char_traits<char> >, char const*, char const*, char const*, std::__1::ios_base&, char) in test-08e701.o
      Dwarf Exception Unwind Info (__eh_frame) in test-08e701.o
ld: symbol(s) not found for architecture x86_64
```
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-darwin"`
 - sandbox: `relaxed`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181252
