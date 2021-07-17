From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] spirv-llvm-translator: 8.0.1 -> 12.0.0
Date: Sat, 17 Jul 2021 15:51:51 +0000
Message-ID: <130127.c881918241@nixpkgs.nixlore.dev>
In-Reply-To: <130127@nixpkgs.nixlore.dev>
References: <130127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130127#issuecomment-881918241
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the actual package behind the attr `spirv-llvm-translator`, build results in
```
[100%] Linking CXX executable llvm-spirv
Undefined symbols for architecture x86_64:
  "operator new[](unsigned long)", referenced from:
      std::__1::basic_filebuf<char, std::__1::char_traits<char> >::imbue(std::__1::locale const&) in llvm-spirv.cpp.o
      std::__1::basic_filebuf<char, std::__1::char_traits<char> >::setbuf(char*, long) in llvm-spirv.cpp.o
  "operator new(unsigned long)", referenced from:
      _main in llvm-spirv.cpp.o
      llvm::cl::list<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >, bool, llvm::cl::parser<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > >::handleOccurrence(unsigned int, llvm::StringRef, llvm::StringRef) in llvm-spirv.cpp.o
      void std::__1::vector<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >, std::__1::allocator<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > >::__push_back_slow_path<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > const&>(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > const&) in llvm-spirv.cpp.o
      std::__1::__function::__func<llvm::ExitOnError::ExitOnError(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >, int)::'lambda'(llvm::Error const&), std::__1::allocator<llvm::ExitOnError::ExitOnError(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >, int)::'lambda'(llvm::Error const&)>, int (llvm::Error const&)>::__clone() const in llvm-spirv.cpp.o
      std::__1::pair<std::__1::__hash_iterator<std::__1::__hash_node<std::__1::__hash_value_type<unsigned int, unsigned long long>, void*>*>, bool> std::__1::__hash_table<std::__1::__hash_value_type<unsigned int, unsigned long long>, std::__1::__unordered_map_hasher<unsigned int, std::__1::__hash_value_type<unsigned int, unsigned long long>, std::__1::hash<unsigned int>, std::__1::equal_to<unsigned int>, true>, std::__1::__unordered_map_equal<unsigned int, std::__1::__hash_value_type<unsigned int, unsigned long long>, std::__1::equal_to<unsigned int>, std::__1::hash<unsigned int>, true>, std::__1::allocator<std::__1::__hash_value_type<unsigned int, unsigned long long> > >::__emplace_unique_key_args<unsigned int, std::__1::piecewise_construct_t const&, std::__1::tuple<unsigned int const&>, std::__1::tuple<> >(unsigned int const&, std::__1::piecewise_construct_t const&, std::__1::tuple<unsigned int const&>&&, std::__1::tuple<>&&) in llvm-spirv.cpp.o
      std::__1::__hash_table<std::__1::__hash_value_type<unsigned int, unsigned long long>, std::__1::__unordered_map_hasher<unsigned int, std::__1::__hash_value_type<unsigned int, unsigned long long>, std::__1::hash<unsigned int>, std::__1::equal_to<unsigned int>, true>, std::__1::__unordered_map_equal<unsigned int, std::__1::__hash_value_type<unsigned int, unsigned long long>, std::__1::equal_to<unsigned int>, std::__1::hash<unsigned int>, true>, std::__1::allocator<std::__1::__hash_value_type<unsigned int, unsigned long long> > >::__rehash(unsigned long) in llvm-spirv.cpp.o
      void std::__1::map<SPIRV::ExtensionID, bool, std::__1::less<SPIRV::ExtensionID>, std::__1::allocator<std::__1::pair<SPIRV::ExtensionID const, bool> > >::insert<std::__1::__map_const_iterator<std::__1::__tree_const_iterator<std::__1::__value_type<SPIRV::ExtensionID, bool>, std::__1::__tree_node<std::__1::__value_type<SPIRV::ExtensionID, bool>, void*>*, long> > >(std::__1::__map_const_iterator<std::__1::__tree_const_iterator<std::__1::__value_type<SPIRV::ExtensionID, bool>, std::__1::__tree_node<std::__1::__value_type<SPIRV::ExtensionID, bool>, void*>*, long> >, std::__1::__map_const_iterator<std::__1::__tree_const_iterator<std::__1::__value_type<SPIRV::ExtensionID, bool>, std::__1::__tree_node<std::__1::__value_type<SPIRV::ExtensionID, bool>, void*>*, long> >) in llvm-spirv.cpp.o
      ...
  "operator delete[](void*)", referenced from:
      parseSpecConstOpt(llvm::StringRef, SPIRV::TranslatorOpts&) in llvm-spirv.cpp.o
      std::__1::unique_ptr<llvm::APFloat [], std::__1::default_delete<llvm::APFloat []> >::reset(std::nullptr_t) in llvm-spirv.cpp.o
      std::__1::basic_filebuf<char, std::__1::char_traits<char> >::~basic_filebuf() in llvm-spirv.cpp.o
      std::__1::basic_filebuf<char, std::__1::char_traits<char> >::imbue(std::__1::locale const&) in llvm-spirv.cpp.o
      std::__1::basic_filebuf<char, std::__1::char_traits<char> >::setbuf(char*, long) in llvm-spirv.cpp.o
      SPIRV::LLVMToSPIRV::transConstant(llvm::Value*) in libLLVMSPIRVLib.a(SPIRVWriter.cpp.o)
      SPIRV::LLVMToSPIRV::transBuiltinToConstant(llvm::StringRef, llvm::CallInst*) in libLLVMSPIRVLib.a(SPIRVWriter.cpp.o)
      ...
  "operator delete(void*)", referenced from:
      llvm::cl::opt<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >, false, llvm::cl::parser<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > >::~opt() in llvm-spirv.cpp.o
      llvm::ExitOnError::~ExitOnError() in llvm-spirv.cpp.o
      parseSpecConstOpt(llvm::StringRef, SPIRV::TranslatorOpts&) in llvm-spirv.cpp.o
      _main in llvm-spirv.cpp.o
      llvm::cl::opt<SPIRV::VersionNumber, false, llvm::cl::parser<SPIRV::VersionNumber> >::~opt() in llvm-spirv.cpp.o
      llvm::cl::parser<SPIRV::VersionNumber>::~parser() in llvm-spirv.cpp.o
      llvm::cl::list<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >, bool, llvm::cl::parser<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > > >::~list() in llvm-spirv.cpp.o
      ...
ld: symbol(s) not found for architecture x86_64
```
on macos 10.15. Unclear what attr the previous error was produced for.
