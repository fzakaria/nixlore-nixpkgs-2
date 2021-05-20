From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg-full broken on Darwin (libglslang not found in configure step)
Date: Thu, 20 May 2021 05:52:30 +0000
Message-ID: <123758.c844721382@nixpkgs.nixlore.dev>
In-Reply-To: <123758@nixpkgs.nixlore.dev>
References: <123758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123758#issuecomment-844721382
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first step towards fixing this is to pass `--cxx=clang++` in addition to `--cc=clang` we already do. It looks like it was trying to invoke g++ for the check.

Now seeing the following linker error locally:
```
LD      libavfilter/libavfilter.7.dylib
Undefined symbols for architecture x86_64:
  "glslang::GlslangToSpv(glslang::TIntermediate const&, std::__1::vector<unsigned int, std::__1::allocator<unsigned int> >&, spv::SpvBuildLogger*, glslang::SpvOptions*)", referenced from:
      _glslang_compile in glslang.o
  "glslang::FinalizeProcess()", referenced from:
      _glslang_uninit in glslang.o
  "glslang::InitializeProcess()", referenced from:
      _glslang_init in glslang.o
  "glslang::TShader::getInfoLog()", referenced from:
      _glslang_compile in glslang.o
  "glslang::TShader::setStrings(char const* const*, int)", referenced from:
      _glslang_compile in glslang.o
  "glslang::TShader::parse(TBuiltInResource const*, int, EProfile, bool, bool, EShMessages, glslang::TShader::Includer&)", referenced from:
      _glslang_compile in glslang.o
  "glslang::TShader::TShader(EShLanguage)", referenced from:
      _glslang_compile in glslang.o
  "glslang::TProgram::getInfoLog()", referenced from:
      _glslang_compile in glslang.o
  "glslang::TProgram::link(EShMessages)", referenced from:
      _glslang_compile in glslang.o
  "glslang::TProgram::TProgram()", referenced from:
      _glslang_compile in glslang.o
  "vtable for __cxxabiv1::__class_type_info", referenced from:
      typeinfo for glslang::TShader::Includer in glslang.o
  NOTE: a missing vtable usually means the first non-inline virtual member function has no definition.
  "vtable for __cxxabiv1::__si_class_type_info", referenced from:
      typeinfo for glslang::TShader::ForbidIncluder in glslang.o
  NOTE: a missing vtable usually means the first non-inline virtual member function has no definition.
  "operator delete(void*)", referenced from:
      _glslang_compile in glslang.o
      glslang::TShader::ForbidIncluder::~ForbidIncluder() in glslang.o
  "operator new(unsigned long)", referenced from:
      _glslang_compile in glslang.o
  "___gxx_personality_v0", referenced from:
      _glslang_compile in glslang.o
      Dwarf Exception Unwind Info (__eh_frame) in glslang.o
ld: symbol(s) not found for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [ffbuild/library.mak:103: libavfilter/libavfilter.7.dylib] Error 1
```
