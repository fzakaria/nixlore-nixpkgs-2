From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] retroarch: fix build on Darwin
Date: Wed, 25 Nov 2020 10:06:12 +0000
Message-ID: <102230.c733606007@nixpkgs.nixlore.dev>
In-Reply-To: <102230@nixpkgs.nixlore.dev>
References: <102230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102230#issuecomment-733606007
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102230` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- libretro.beetle-psx-hw
- libretro.citra
- libretro.fbalpha2012
- libretro.fbneo
- libretro.mupen64plus
- libretro.picodrive

  14 packages failed to build:

- libretro.beetle-gba
- libretro.beetle-lynx
- libretro.beetle-pcfx
- libretro.beetle-snes
- libretro.beetle-supergrafx
- libretro.beetle-vb
- libretro.beetle-wswan
- libretro.desmume
- libretro.desmume2015
- libretro.dosbox
- libretro.gambatte
- libretro.mame
- libretro.stella2014
- libretro.tgbdual

  53 packages built:

- libretro.atari800
- libretro.beetle-ngp
- libretro.beetle-pce-fast
- libretro.beetle-psx
- libretro.bluemsx
- libretro.bsnes-mercury
- libretro.dolphin
- libretro.eightyone
- libretro.fceumm
- libretro.fmsx
- libretro.freeintv
- libretro.genesis-plus-gx
- libretro.gpsp
- libretro.gw
- libretro.handy
- libretro.hatari
- libretro.mame2000
- libretro.mame2003
- libretro.mame2003-plus
- libretro.mame2010
- libretro.mame2015
- libretro.mame2016
- libretro.mesen
- libretro.meteor
- libretro.mgba
- libretro.neocd
- libretro.nestopia
- libretro.np2kai
- libretro.o2em
- libretro.opera
- libretro.parallel-n64
- libretro.pcsx_rearmed
- libretro.play
- libretro.ppsspp
- libretro.prboom
- libretro.prosystem
- libretro.quicknes
- libretro.sameboy
- libretro.scummvm
- libretro.smsplus-gx
- libretro.snes9x
- libretro.snes9x2002
- libretro.snes9x2005
- libretro.snes9x2010
- libretro.stella
- libretro.tic80
- libretro.vba-m
- libretro.vba-next
- libretro.vecx
- libretro.virtualjaguar
- libretro.yabause
- retroarch
- retroarchBare

beetle-gba:
```
ld: warning: OS version (10.1.0) too small, changing to 10.4.0
Undefined symbols for architecture x86_64:
  "__Unwind_Resume", referenced from:
      MDFN_GetSettingS(char const*) in settings.o
      void std::__1::vector<__CHEATF, std::__1::allocator<__CHEATF> >::__push_back_slow_path<__CHEATF const&>(__CHEATF const&) in mempatcher.o
      MDFN_DumpToFile(char const*, int, void const*, unsigned long long) in file.o
      void std::__1::vector<PtrLengthPair, std::__1::allocator<PtrLengthPair> >::__push_back_slow_path<PtrLengthPair>(PtrLengthPair&&) in file.o
      Stereo_Buffer::Stereo_Buffer() in Stereo_Buffer.o
      Stereo_Buffer::Stereo_Buffer() in Stereo_Buffer.o
      _retro_load_game in libretro.o
      ...
ld: symbol(s) not found for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:312: mednafen_gba_libretro.dylib] Error 1
```
beetl-lynx
```
ld: warning: OS version (10.1.0) too small, changing to 10.4.0
Undefined symbols for architecture x86_64:
  "__Unwind_Resume", referenced from:
      CCart::CCart(MDFNFILE*) in cart.o
      CMikie::CMikie(CSystem&) in mikie.o
      CRam::CRam(MDFNFILE*) in ram.o
      CSystem::CSystem(MDFNFILE*) in system.o
      Load(MDFNFILE*) in system.o
      MDFN_GetSettingS(char const*) in settings.o
      void std::__1::vector<__CHEATF, std::__1::allocator<__CHEATF> >::__push_back_slow_path<__CHEATF const&>(__CHEATF const&) in mempatcher.o
      ...
ld: symbol(s) not found for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:615: mednafen_lynx_libretro.dylib] Error 1
```
beetle-pcfx
```
ld: warning: OS version (10.1.0) too small, changing to 10.4.0
Undefined symbols for architecture x86_64:
  "__Unwind_Resume", referenced from:
      SoundBox_SetSoundRate(unsigned int) in soundbox.o
      SoundBox_Init(bool, bool) in soundbox.o
      OwlResampler::OwlResampler(double, double, double, double, int) in OwlResampler.o
      std::__1::vector<int, std::__1::allocator<int> >::__append(unsigned long) in OwlResampler.o
      void std::__1::vector<void*, std::__1::allocator<void*> >::__push_back_slow_path<void*>(void*&&) in v810_cpu.o
      void MDFN::LEPacker::operator^<unsigned int>(unsigned int&) in vdc_video.o
      void MDFN::LEPacker::operator^<unsigned char>(unsigned char&) in vdc_video.o
      ...
ld: symbol(s) not found for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:524: mednafen_pcfx_libretro.dylib] Error 1
```
beetle-snes:
```
ld: warning: OS version (10.1.0) too small, changing to 10.4.0
Undefined symbols for architecture x86_64:
  "__Unwind_Resume", referenced from:
      Load(char const*, MDFNFILE*) in interface.o
      StateAction(StateMem*, int, int) in interface.o
      SaveMemorySub(bool, char const*, SNES::MappedRAM*, SNES::MappedRAM*) in interface.o
      void std::__1::vector<PtrLengthPair, std::__1::allocator<PtrLengthPair> >::__push_back_slow_path<PtrLengthPair>(PtrLengthPair&&) in interface.o
      std::__1::vector<unsigned int, std::__1::allocator<unsigned int> >::__append(unsigned long) in interface.o
      SNES::Cheat::Cheat() in cheat.o
      SNES::Cheat::decode(char const*, unsigned int&, unsigned char&, SNES::Cheat::Type&) in cheat.o
      ...
ld: symbol(s) not found for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:314: mednafen_snes_libretro.dylib] Error 1
```
beetle-supergrafx
```
CC libretro-common/string/stdstring.c
ld: warning: OS version (10.1.0) too small, changing to 10.4.0
Undefined symbols for architecture x86_64:
  "__Unwind_Resume", referenced from:
      LoadCommonPre() in pce.o
      LoadCommon() in pce.o
      LoadCD(std::__1::vector<CDIF*, std::__1::allocator<CDIF*> >*) in pce.o
      std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > std::__1::operator+<char, std::__1::char_traits<char>, std::__1::allocator<char> >(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > const&, char) in pce.o
      HuC_LoadCD(char const*) in huc.o
      __GLOBAL__sub_I_pcecd.cpp in pcecd.o
      __GLOBAL__sub_I_pcecd_drive.cpp in pcecd_drive.o
      ...
ld: symbol(s) not found for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:515: mednafen_supergrafx_libretro.dylib] Error 1
```
beetle-vb:
```
ld: warning: OS version (10.1.0) too small, changing to 10.4.0
Undefined symbols for architecture x86_64:
  "__Unwind_Resume", referenced from:
      void std::__1::vector<void*, std::__1::allocator<void*> >::__push_back_slow_path<void*>(void*&&) in v810_cpu.o
      void std::__1::vector<__CHEATF, std::__1::allocator<__CHEATF> >::__push_back_slow_path<__CHEATF const&>(__CHEATF const&) in mempatcher.o
      _retro_load_game in libretro.o
      void std::__1::vector<unsigned int, std::__1::allocator<unsigned int> >::__push_back_slow_path<unsigned int>(unsigned int&&) in libretro.o
ld: symbol(s) not found for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:573: mednafen_vb_libretro.dylib] Error 1
```
beetle-wswan:
```
2 warnings generated.
clang++ -o mednafen_wswan_libretro.dylib mednafen/wswan/gfx.o mednafen/wswan/wswan-memory.o mednafen/wswan/v30mz.o mednafen/wswan/sound.o mednafen/wswan/tcache.o mednafen/wswan/interrupt.o mednafen/wswan/eeprom.o mednafen/wswan/rtc.o mednafen/sound/Blip_Buffer.o mednafen/settings.o mednafen/state.o mednafen/mempatcher.o libretro.o libretro-common/compat/compat_strl.o libretro-common/compat/compat_snprintf.o -fPIC -mmacosx-version-min=10.1 -dynamiclib
ld: warning: OS version (10.1.0) too small, changing to 10.4.0
Undefined symbols for architecture x86_64:
  "__Unwind_Resume", referenced from:
      WSwan_SoundInit() in sound.o
      void std::__1::vector<__CHEATF, std::__1::allocator<__CHEATF> >::__push_back_slow_path<__CHEATF const&>(__CHEATF const&) in mempatcher.o
ld: symbol(s) not found for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:585: mednafen_wswan_libretro.dylib] Error 1
```
libretro.desmume
```
Undefined symbols for architecture x86_64:
  "__Unwind_Resume", referenced from:
      MovieData::MovieData(bool) in movie.o
      MovieData::installGuid(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >&) in movie.o
      MovieData::installComment(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >&) in movie.o
      MovieData::dump(EMUFILE&, bool) in movie.o
      readUntilWhitespace(EMUFILE&) in movie.o
      readUntilNewline(EMUFILE&) in movie.o
      LoadFM2(MovieData&, EMUFILE&, int, bool) in movie.o
      ...
ld: symbol(s) not found for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile.libretro:622: desmume_libretro.dylib] Error 1
```
libretro.desmume2015
```
Undefined symbols for architecture x86_64:
  "__Unwind_Resume", referenced from:
      EMUFILE::readAllBytes(std::__1::vector<unsigned char, std::__1::allocator<unsigned char> >*, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > const&) in emufile.o
      EMUFILE_FILE::memwrap() in emufile.o
      EMUFILE::readMemoryStream(EMUFILE_MEMORY*) in emufile.o
      CFIRMWARE::GetExternalFilePath() in firmware.o
      PathInfo::SwitchPath(PathInfo::Action, PathInfo::KnownPath, char*) in firmware.o
      GPUEngineA::GPUEngineA() in GPU.o
      GPUSubsystem::GPUSubsystem() in GPU.o
      ...
ld: symbol(s) not found for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile.libretro:358: desmume2015_libretro.dylib] Error 1
```
libretro.dosbox
```
Undefined symbols for architecture x86_64:
  "__Unwind_Resume", referenced from:
      DOSBOX_Init() in dosbox.o
      DOSBOX_RealInit(Section*) in dosbox.o
      Prop_int::SetMinMax(Value const&, Value const&) in dosbox.o
      update_dosbox_variable(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >, std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> >) in libretro.o
      std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > std::__1::operator+<char, std::__1::char_traits<char>, std::__1::allocator<char> >(std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char> > const&, char const*) in libretro.o
      check_variables() in libretro.o
      wrap_dosbox() in libretro.o
      ...
ld: symbol(s) not found for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile.libretro:227: dosbox_libretro.dylib] Error 1
```
libretro.gambatte
```
ld: warning: OS version (10.1.0) too small, changing to 10.4.0
0  0x105d3ba51  __assert_rtn + 129
1  0x105f14444  ld::passes::stubs::x86_64::classic::LazyPointerAtom::LazyPointerAtom(ld::passes::stubs::Pass&, ld::Atom const&, bool, bool) + 420
2  0x105f11c6a  ld::passes::stubs::Pass::makeStub(ld::Atom const&, bool) + 2762
3  0x105f12c5f  ld::passes::stubs::Pass::process(ld::Internal&) + 2511
4  0x105f132c0  ld::passes::stubs::doPass(Options const&, ld::Internal&) + 128
5  0x105d3cff4  main + 1860
A linker snapshot was created at:
        /tmp/gambatte_libretro.dylib-2020-10-25-093425.ld-snapshot
ld: Assertion failed: (targetAtom != NULL), function Fixup, file ../../../../ld64/src/ld/ld.hpp, line 776.
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile.libretro:660: gambatte_libretro.dylib] Error 1
```
libretro.mame
```
In file included from ../../../../../src/emu/http.cpp:17:                                                                                                                                   In file included from ../../../../../src/lib/util/server_ws_impl.hpp:8:                                                                                                                     In file included from ../../../../../src/osd/asio.h:34:                                                                                                                                     In file included from ../../../../../3rdparty/asio/include/asio.hpp:69:                                                                                                                     In file included from ../../../../../3rdparty/asio/include/asio/ip/address.hpp:24:                                                                                                          ../../../../../3rdparty/asio/include/asio/ip/address_v4.hpp:294:5: error: unknown type name 'string_view'; did you mean 'std::string_view'?                                                     string_view str, asio::error_code& ec);                                                                                                                                                     ^~~~~~~~~~~                                                                                                                                                                                 std::string_view
```
libretro.stella2014
```
ld: warning: OS version (10.1.0) too small, changing to 10.4.0
Undefined symbols for architecture x86_64:
  "__Unwind_Resume", referenced from:
      SoundSDL::SoundSDL(OSystem*) in SoundSDL.o
      SoundSDL::SoundSDL(OSystem*) in SoundSDL.o
      SoundSDL::setEnabled(bool) in SoundSDL.o
      SoundSDL::open() in SoundSDL.o
      std::__1::basic_ostream<char, std::__1::char_traits<char> >::operator<<(int) in SoundSDL.o
      SoundSDL::setVolume(int) in SoundSDL.o
      SoundSDL::adjustVolume(signed char) in SoundSDL.o
      ...
ld: symbol(s) not found for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:651: stella2014_libretro.dylib] Error 1
```
libretro.tgbdual
```
ld: warning: OS version (10.1.0) too small, changing to 10.4.0
Undefined symbols for architecture x86_64:
  "__Unwind_Resume", referenced from:
      gb::gb(renderer*, bool, bool) in gb.o
      _retro_load_game in libretro.o
      _retro_load_game_special in libretro.o
ld: symbol(s) not found for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:575: tgbdual_libretro.dylib] Error 1
```
