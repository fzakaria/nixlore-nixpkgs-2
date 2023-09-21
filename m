From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] ld64: init at 951.9
Date: Thu, 21 Sep 2023 22:33:52 +0000
Message-ID: <256590.patch.75f187f60674@nixpkgs.nixlore.dev>
In-Reply-To: <256590@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590/commits/75f187f606749a190e2ff4957f9f66b76bf8f6a0
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-Use-std-atomics-and-std-mutex.patch  |  181 +++
 ...02-Avoid-UB-when-std-vector-is-empty.patch | 1239 +++++++++++++++++
 .../ld/ld64/0003-Support-LTO-in-nixpkgs.patch |   48 +
 ...ob_a_linker_signature-implementation.patch |  113 ++
 ...SL-based-CoreCrypto-digest-functions.patch |  311 +++++
 ...rching-in-standard-library-locations.patch |   25 +
 pkgs/by-name/ld/ld64/gen_compile_stubs.py     |    8 +
 pkgs/by-name/ld/ld64/meson.build              |  248 ++++
 pkgs/by-name/ld/ld64/package.nix              |  183 +++
 9 files changed, 2356 insertions(+)
 create mode 100644 pkgs/by-name/ld/ld64/0001-Use-std-atomics-and-std-mutex.patch
 create mode 100644 pkgs/by-name/ld/ld64/0002-Avoid-UB-when-std-vector-is-empty.patch
 create mode 100644 pkgs/by-name/ld/ld64/0003-Support-LTO-in-nixpkgs.patch
 create mode 100644 pkgs/by-name/ld/ld64/0004-Add-libcd_is_blob_a_linker_signature-implementation.patch
 create mode 100644 pkgs/by-name/ld/ld64/0005-Add-OpenSSL-based-CoreCrypto-digest-functions.patch
 create mode 100644 pkgs/by-name/ld/ld64/0006-Disable-searching-in-standard-library-locations.patch
 create mode 100644 pkgs/by-name/ld/ld64/gen_compile_stubs.py
 create mode 100644 pkgs/by-name/ld/ld64/meson.build
 create mode 100644 pkgs/by-name/ld/ld64/package.nix

diff --git a/pkgs/by-name/ld/ld64/0001-Use-std-atomics-and-std-mutex.patch b/pkgs/by-name/ld/ld64/0001-Use-std-atomics-and-std-mutex.patch
new file mode 100644
index 000000000000..386d6eb3d6c7
--- /dev/null
+++ b/pkgs/by-name/ld/ld64/0001-Use-std-atomics-and-std-mutex.patch
@@ -0,0 +1,181 @@
+From 8b0a9036cdc9b6c43cb86a1a7a8004dbb6aec197 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Sat, 6 Apr 2024 20:29:25 -0400
+Subject: [PATCH 1/6] Use std::atomics and std::mutex
+
+---
+ src/ld/InputFiles.cpp | 13 ++++++-------
+ src/ld/InputFiles.h   |  9 +++++----
+ src/ld/OutputFile.cpp | 13 ++++++-------
+ src/ld/ld.cpp         | 11 +++++------
+ 4 files changed, 22 insertions(+), 24 deletions(-)
+
+diff --git a/src/ld/InputFiles.cpp b/src/ld/InputFiles.cpp
+index ec53a60..427ab09 100644
+--- a/src/ld/InputFiles.cpp
++++ b/src/ld/InputFiles.cpp
+@@ -42,7 +42,6 @@
+ #include <mach-o/dyld.h>
+ #include <mach-o/fat.h>
+ #include <sys/sysctl.h>
+-#include <libkern/OSAtomic.h>
+ #if HAVE_LIBDISPATCH
+ #include <dispatch/dispatch.h>
+ #endif
+@@ -387,16 +386,16 @@ ld::File* InputFiles::makeFile(const Options::FileInfo& info, bool indirectDylib
+ 
+ 	ld::relocatable::File* objResult = mach_o::relocatable::parse(p, len, info.path, info.modTime, info.ordinal, objOpts);
+ 	if ( objResult != NULL ) {
+-		OSAtomicAdd64(len, &_totalObjectSize);
+-		OSAtomicIncrement32(&_totalObjectLoaded);
++		_totalObjectSize += len;
++		++_totalObjectLoaded;
+ 		return objResult;
+ 	}
+ 
+ 	// see if it is an llvm object file
+ 	objResult = lto::parse(p, len, info.path, info.modTime, info.ordinal, _options.architecture(), _options.subArchitecture(), _options.logAllFiles(), _options.verboseOptimizationHints());
+ 	if ( objResult != NULL ) {
+-		OSAtomicAdd64(len, &_totalObjectSize);
+-		OSAtomicIncrement32(&_totalObjectLoaded);
++		_totalObjectSize += len;
++		++_totalObjectLoaded;
+ 		return objResult;
+ 	}
+ 
+@@ -444,8 +443,8 @@ ld::File* InputFiles::makeFile(const Options::FileInfo& info, bool indirectDylib
+ 	ld::archive::File* archiveResult = ::archive::parse(p, len, info.path, info.modTime, info.ordinal, archOpts);
+ 	if ( archiveResult != NULL ) {
+ 	
+-		OSAtomicAdd64(len, &_totalArchiveSize);
+-		OSAtomicIncrement32(&_totalArchivesLoaded);
++		_totalArchiveSize += len;
++		++_totalArchivesLoaded;
+ 		return archiveResult;
+ 	}
+ 	
+diff --git a/src/ld/InputFiles.h b/src/ld/InputFiles.h
+index c18ccf8..ffff26b 100644
+--- a/src/ld/InputFiles.h
++++ b/src/ld/InputFiles.h
+@@ -46,6 +46,7 @@
+ #include <pthread.h>
+ #endif
+ 
++#include <atomic>
+ #include <vector>
+ 
+ #include "Options.h"
+@@ -78,10 +79,10 @@ public:
+ 	size_t						count() const { return _inputFiles.size(); }
+ 
+ 	// for -print_statistics
+-	volatile int64_t			_totalObjectSize;
+-	volatile int64_t			_totalArchiveSize;
+-	volatile int32_t			_totalObjectLoaded;
+-	volatile int32_t			_totalArchivesLoaded;
++	std::atomic<int64_t>			_totalObjectSize;
++	std::atomic<int64_t>			_totalArchiveSize;
++	std::atomic<int32_t>			_totalObjectLoaded;
++	std::atomic<int32_t>			_totalArchivesLoaded;
+ 	         int32_t			_totalDylibsLoaded;
+ 	
+ 	
+diff --git a/src/ld/OutputFile.cpp b/src/ld/OutputFile.cpp
+index 5055d1f..ff3d430 100644
+--- a/src/ld/OutputFile.cpp
++++ b/src/ld/OutputFile.cpp
+@@ -43,11 +43,10 @@
+ #include <mach-o/dyld.h>
+ #include <mach-o/fat.h>
+ #include <dispatch/dispatch.h>
+-#include <os/lock_private.h>
+ extern "C" {
+     #include <corecrypto/ccsha2.h>
+ }
+-#include <string>
++#include <mutex>
+ #include <string>
+ #include <list>
+ #include <algorithm>
+@@ -1315,7 +1314,7 @@ void OutputFile::rangeCheckRISCVBranch20(int64_t displacement, ld::Internal& sta
+ 
+ 
+ #if SUPPORT_ARCH_arm64e
+-static os_lock_unfair_s  sAuthenticatedFixupDataLock = OS_LOCK_UNFAIR_INIT; // to serialize building of _authenticatedFixupData
++static std::mutex sAuthenticatedFixupDataLock; // to serialize building of _authenticatedFixupData
+ #endif
+ 
+ void OutputFile::applyFixUps(ld::Internal& state, uint64_t mhAddress, const ld::Atom* atom, uint8_t* buffer)
+@@ -1690,11 +1689,11 @@ void OutputFile::applyFixUps(ld::Internal& state, uint64_t mhAddress, const ld::
+ 					}
+ 					else {
+ 						auto fixupOffset = (uintptr_t)(fixUpLocation - mhAddress);
+-						os_lock_lock(&sAuthenticatedFixupDataLock);
++						sAuthenticatedFixupDataLock.lock();
+ 							assert(_authenticatedFixupData.find(fixupOffset) == _authenticatedFixupData.end());
+ 							auto authneticatedData = std::make_pair(authData, accumulator);
+ 							_authenticatedFixupData[fixupOffset] = authneticatedData;
+-						os_lock_unlock(&sAuthenticatedFixupDataLock);
++						sAuthenticatedFixupDataLock.unlock();
+ 						// Zero out this entry which we will expect later.
+ 						set64LE(fixUpLocation, 0);
+ 					}
+@@ -1721,11 +1720,11 @@ void OutputFile::applyFixUps(ld::Internal& state, uint64_t mhAddress, const ld::
+ 					}
+ 					else {
+ 						auto fixupOffset = (uintptr_t)(fixUpLocation - mhAddress);
+-						os_lock_lock(&sAuthenticatedFixupDataLock);
++						sAuthenticatedFixupDataLock.lock();
+ 							assert(_authenticatedFixupData.find(fixupOffset) == _authenticatedFixupData.end());
+ 							auto authneticatedData = std::make_pair(authData, accumulator);
+ 							_authenticatedFixupData[fixupOffset] = authneticatedData;
+-						os_lock_unlock(&sAuthenticatedFixupDataLock);
++						sAuthenticatedFixupDataLock.unlock();
+ 						// Zero out this entry which we will expect later.
+ 						set64LE(fixUpLocation, 0);
+ 					}
+diff --git a/src/ld/ld.cpp b/src/ld/ld.cpp
+index b7590a3..f1bf9df 100644
+--- a/src/ld/ld.cpp
++++ b/src/ld/ld.cpp
+@@ -47,9 +47,8 @@ extern "C" double log2 ( double );
+ #include <mach-o/dyld.h>
+ #include <dlfcn.h>
+ #include <AvailabilityMacros.h>
+-#include <os/lock_private.h>
+ 
+-#include <string>
++#include <mutex>
+ #include <map>
+ #include <set>
+ #include <string>
+@@ -1603,8 +1602,8 @@ int main(int argc, const char* argv[])
+ 								statistics.vmEnd.faults-statistics.vmStart.faults);
+ 			fprintf(stderr, "memory active: %lu, wired: %lu\n", statistics.vmEnd.active_count * vm_page_size, statistics.vmEnd.wire_count * vm_page_size);
+ 			char temp[40];
+-			fprintf(stderr, "processed %3u object files,  totaling %15s bytes\n", inputFiles._totalObjectLoaded, commatize(inputFiles._totalObjectSize, temp));
+-			fprintf(stderr, "processed %3u archive files, totaling %15s bytes\n", inputFiles._totalArchivesLoaded, commatize(inputFiles._totalArchiveSize, temp));
++			fprintf(stderr, "processed %3u object files,  totaling %15s bytes\n", inputFiles._totalObjectLoaded.load(), commatize(inputFiles._totalObjectSize.load(), temp));
++			fprintf(stderr, "processed %3u archive files, totaling %15s bytes\n", inputFiles._totalArchivesLoaded.load(), commatize(inputFiles._totalArchiveSize.load(), temp));
+ 			fprintf(stderr, "processed %3u dylib files\n", inputFiles._totalDylibsLoaded);
+ 			fprintf(stderr, "wrote output file            totaling %15s bytes\n", commatize(out.fileSize(), temp));
+ 		}
+@@ -1634,12 +1633,12 @@ int main(int argc, const char* argv[])
+ #ifndef NDEBUG
+ 
+ //  now that the linker is multi-threaded, only allow one assert() to be processed 
+-static os_lock_unfair_s  sAssertLock = OS_LOCK_UNFAIR_INIT;
++static std::mutex sAssertLock;
+ 
+ // implement assert() function to print out a backtrace before aborting
+ void __assert_rtn(const char* func, const char* file, int line, const char* failedexpr)
+ {
+-	os_lock_lock(&sAssertLock);
++    sAssertLock.lock();
+ 
+     Snapshot *snapshot = Snapshot::globalSnapshot;
+     
+-- 
+2.42.0
+
diff --git a/pkgs/by-name/ld/ld64/0002-Avoid-UB-when-std-vector-is-empty.patch b/pkgs/by-name/ld/ld64/0002-Avoid-UB-when-std-vector-is-empty.patch
new file mode 100644
index 000000000000..88bd41ecb97c
--- /dev/null
+++ b/pkgs/by-name/ld/ld64/0002-Avoid-UB-when-std-vector-is-empty.patch
@@ -0,0 +1,1239 @@
+From e4434c35b2922bbcf1034ccfc985c33cf6afc90b Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Sun, 7 Apr 2024 13:37:58 -0400
+Subject: [PATCH 2/6] Avoid UB when std::vector is empty
+
+---
+ src/ld/LinkEdit.hpp                         |  2 +-
+ src/ld/LinkEditClassic.hpp                  |  6 +--
+ src/ld/Options.h                            | 12 ++---
+ src/ld/Resolver.cpp                         |  4 +-
+ src/ld/parsers/generic_dylib_file.hpp       |  4 +-
+ src/ld/parsers/lto_file.cpp                 |  8 ++--
+ src/ld/parsers/macho_relocatable_file.cpp   | 16 +++----
+ src/ld/passes/branch_island.cpp             | 16 +++----
+ src/ld/passes/branch_shim.cpp               | 20 ++++----
+ src/ld/passes/code_dedup.cpp                |  4 +-
+ src/ld/passes/compact_unwind.cpp            |  8 ++--
+ src/ld/passes/dtrace_dof.cpp                |  4 +-
+ src/ld/passes/got.cpp                       |  6 +--
+ src/ld/passes/inits.cpp                     |  4 +-
+ src/ld/passes/objc.cpp                      | 20 ++++----
+ src/ld/passes/objc_constants.cpp            |  2 +-
+ src/ld/passes/objc_stubs.cpp                | 16 +++----
+ src/ld/passes/stubs/stub_arm.hpp            | 52 ++++++++++-----------
+ src/ld/passes/stubs/stub_arm64.hpp          | 32 ++++++-------
+ src/ld/passes/stubs/stub_arm64_32.hpp       | 32 ++++++-------
+ src/ld/passes/stubs/stub_arm64e.hpp         | 20 ++++----
+ src/ld/passes/stubs/stub_arm_classic.hpp    | 12 ++---
+ src/ld/passes/stubs/stub_x86.hpp            | 32 ++++++-------
+ src/ld/passes/stubs/stub_x86_64.hpp         | 32 ++++++-------
+ src/ld/passes/stubs/stub_x86_64_classic.hpp | 12 ++---
+ src/ld/passes/stubs/stub_x86_classic.hpp    | 12 ++---
+ src/ld/passes/tlvp.cpp                      |  2 +-
+ src/mach_o/ExportsTrie.cpp                  |  4 +-
+ 28 files changed, 197 insertions(+), 197 deletions(-)
+
+diff --git a/src/ld/LinkEdit.hpp b/src/ld/LinkEdit.hpp
+index 2d72109..acd3e5c 100644
+--- a/src/ld/LinkEdit.hpp
++++ b/src/ld/LinkEdit.hpp
+@@ -56,7 +56,7 @@ public:
+ 	std::vector<uint8_t>& bytes() { return _data; }
+ 	unsigned long size() const { return _data.size(); }
+ 	void reserve(unsigned long l) { _data.reserve(l); }
+-	const uint8_t* start() const { return &_data[0]; }
++	const uint8_t* start() const { return _data.data(); }
+ 
+ 	void append_uleb128(uint64_t value) {
+ 		uint8_t byte;
+diff --git a/src/ld/LinkEditClassic.hpp b/src/ld/LinkEditClassic.hpp
+index 9bf8c0b..7add285 100644
+--- a/src/ld/LinkEditClassic.hpp
++++ b/src/ld/LinkEditClassic.hpp
+@@ -754,11 +754,11 @@ uint64_t SymbolTableAtom<A>::size() const
+ template <typename A>
+ void SymbolTableAtom<A>::copyRawContent(uint8_t buffer[]) const
+ {
+-	memcpy(&buffer[this->_writer._localSymbolsStartIndex*sizeof(macho_nlist<P>)], &_locals[0], 
++	memcpy(&buffer[this->_writer._localSymbolsStartIndex*sizeof(macho_nlist<P>)], _locals.data(),
+ 												this->_writer._localSymbolsCount*sizeof(macho_nlist<P>));
+-	memcpy(&buffer[this->_writer._globalSymbolsStartIndex*sizeof(macho_nlist<P>)], &_globals[0],
++	memcpy(&buffer[this->_writer._globalSymbolsStartIndex*sizeof(macho_nlist<P>)], _globals.data(),
+ 												this->_writer._globalSymbolsCount*sizeof(macho_nlist<P>));
+-	memcpy(&buffer[this->_writer._importSymbolsStartIndex *sizeof(macho_nlist<P>)], &_imports[0], 
++	memcpy(&buffer[this->_writer._importSymbolsStartIndex *sizeof(macho_nlist<P>)], _imports.data(), 
+ 												this->_writer._importSymbolsCount*sizeof(macho_nlist<P>));
+ }
+ 
+diff --git a/src/ld/Options.h b/src/ld/Options.h
+index 4cf09a1..3900a71 100644
+--- a/src/ld/Options.h
++++ b/src/ld/Options.h
+@@ -358,15 +358,15 @@ public:
+ 	uint64_t					customStackAddr() const { return fStackAddr; }
+ 	bool						hasExecutableStack() const { return fExecutableStack; }
+ 	bool						hasNonExecutableHeap() const { return fNonExecutableHeap; }
+-	UndefinesIterator			initialUndefinesBegin() const { return &fInitialUndefines[0]; }
+-	UndefinesIterator			initialUndefinesEnd() const { return &fInitialUndefines[fInitialUndefines.size()]; }
++	UndefinesIterator			initialUndefinesBegin() const { return fInitialUndefines.data(); }
++	UndefinesIterator			initialUndefinesEnd() const { return fInitialUndefines.data() + fInitialUndefines.size(); }
+ 	const std::vector<const char*>&	initialUndefines() const { return fInitialUndefines; }
+ 	bool						printWhyLive(const char* name) const;
+ 	bool						printWhyLive() const { return !fWhyLive.empty(); }
+ 	uint32_t					minimumHeaderPad() const { return fMinimumHeaderPad; }
+ 	bool						maxMminimumHeaderPad() const { return fMaxMinimumHeaderPad; }
+-	ExtraSection::const_iterator	extraSectionsBegin() const { return &fExtraSections[0]; }
+-	ExtraSection::const_iterator	extraSectionsEnd() const { return &fExtraSections[fExtraSections.size()]; }
++	ExtraSection::const_iterator	extraSectionsBegin() const { return fExtraSections.data(); }
++	ExtraSection::const_iterator	extraSectionsEnd() const { return fExtraSections.data() + fExtraSections.size(); }
+ 	CommonsMode					commonsMode() const { return fCommonsMode; }
+ 	bool						warnCommons() const { return fWarnCommons; }
+ 	bool						keepRelocations();
+@@ -389,8 +389,8 @@ public:
+ 	const char*					dTraceScriptName() { return fDtraceScriptName; }
+ 	bool						dTrace() { return (fDtraceScriptName != NULL); }
+ 	unsigned long				orderedSymbolsCount() const { return fOrderedSymbols.size(); }
+-	OrderedSymbolsIterator		orderedSymbolsBegin() const { return &fOrderedSymbols[0]; }
+-	OrderedSymbolsIterator		orderedSymbolsEnd() const { return &fOrderedSymbols[fOrderedSymbols.size()]; }
++	OrderedSymbolsIterator		orderedSymbolsBegin() const { return fOrderedSymbols.data(); }
++	OrderedSymbolsIterator		orderedSymbolsEnd() const { return fOrderedSymbols.data() + fOrderedSymbols.size(); }
+ 	uint64_t					baseWritableAddress() { return fBaseWritableAddress; }
+ 	uint64_t					segmentAlignment() const { return fSegmentAlignment; }
+ 	uint64_t					segPageSize(const char* segName) const;
+diff --git a/src/ld/Resolver.cpp b/src/ld/Resolver.cpp
+index 063d2b4..9d7d86a 100644
+--- a/src/ld/Resolver.cpp
++++ b/src/ld/Resolver.cpp
+@@ -130,8 +130,8 @@ public:
+ 															{ return _aliasOf.contentHash(ibt);  }
+ 	virtual bool						canCoalesceWith(const ld::Atom& rhs, const class ld::IndirectBindingTable& ibt) const 
+ 															{ return _aliasOf.canCoalesceWith(rhs,ibt); }
+-	virtual ld::Fixup::iterator				fixupsBegin() const	{ return (ld::Fixup*)&_fixup; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const	{ return &((ld::Fixup*)&_fixup)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const	{ return const_cast<ld::Fixup*>(&_fixup); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const	{ return const_cast<ld::Fixup*>(&_fixup + 1); }
+ 	virtual ld::Atom::UnwindInfo::iterator	beginUnwind() const { return  NULL; }
+ 	virtual ld::Atom::UnwindInfo::iterator	endUnwind() const	{ return NULL; }
+ 	virtual ld::Atom::LineInfo::iterator	beginLineInfo() const { return  NULL; }
+diff --git a/src/ld/parsers/generic_dylib_file.hpp b/src/ld/parsers/generic_dylib_file.hpp
+index f6a38b4..52898e1 100644
+--- a/src/ld/parsers/generic_dylib_file.hpp
++++ b/src/ld/parsers/generic_dylib_file.hpp
+@@ -80,8 +80,8 @@ public:
+ 	virtual const char*				name() const override final { return "import-atom"; }
+ 	virtual uint64_t				size() const override final { return 0; }
+ 	virtual uint64_t				objectAddress() const override final { return 0; }
+-	virtual ld::Fixup::iterator		fixupsBegin() const	override final { return &_undefs[0]; }
+-	virtual ld::Fixup::iterator		fixupsEnd()	const override final { return &_undefs[_undefs.size()]; }
++	virtual ld::Fixup::iterator		fixupsBegin() const	override final { return _undefs.data(); }
++	virtual ld::Fixup::iterator		fixupsEnd()	const override final { return _undefs.data() + _undefs.size(); }
+ 	virtual void					copyRawContent(uint8_t buffer[]) const override final { }
+ 
+ 	virtual void					setScope(Scope)		{ }
+diff --git a/src/ld/parsers/lto_file.cpp b/src/ld/parsers/lto_file.cpp
+index 80e35bf..5318212 100644
+--- a/src/ld/parsers/lto_file.cpp
++++ b/src/ld/parsers/lto_file.cpp
+@@ -73,8 +73,8 @@ public:
+ 	uint64_t							size() const override		{ return 0; }
+ 	uint64_t							objectAddress() const override { return 0; }
+ 	void								copyRawContent(uint8_t buffer[]) const override { }
+-	ld::Fixup::iterator					fixupsBegin() const override	{ return &_undefs[0]; }
+-	ld::Fixup::iterator					fixupsEnd()	const override 	{ return &_undefs[_undefs.size()]; }
++	ld::Fixup::iterator					fixupsBegin() const override	{ return _undefs.data(); }
++	ld::Fixup::iterator					fixupsEnd()	const override 	{ return _undefs.data() + _undefs.size(); }
+ 
+ 	// for adding references to symbols outside bitcode file
+ 	void										addReference(const char* nm)
+@@ -188,9 +188,9 @@ public:
+ 	bool						canCoalesceWith(const ld::Atom& rhs, const class ld::IndirectBindingTable& ibt) const override
+ 															{ return (_compiledAtom ? _compiledAtom->canCoalesceWith(rhs,ibt) : false); }
+ 	ld::Fixup::iterator				fixupsBegin() const override
+-															{ return (_compiledAtom ? _compiledAtom->fixupsBegin() : (ld::Fixup*)&_file._fixupToInternal); }
++															{ return (_compiledAtom ? _compiledAtom->fixupsBegin() : &_file._fixupToInternal); }
+ 	ld::Fixup::iterator				fixupsEnd() const override
+-															{ return (_compiledAtom ? _compiledAtom->fixupsEnd() : &((ld::Fixup*)&_file._fixupToInternal)[1]); }
++															{ return (_compiledAtom ? _compiledAtom->fixupsEnd() : (&_file._fixupToInternal + 1)); }
+ 	ld::Atom::UnwindInfo::iterator	beginUnwind() const override
+ 															{ return (_compiledAtom ? _compiledAtom->beginUnwind() : NULL); }
+ 	ld::Atom::UnwindInfo::iterator	endUnwind() const override
+diff --git a/src/ld/parsers/macho_relocatable_file.cpp b/src/ld/parsers/macho_relocatable_file.cpp
+index 4497169..b9a3694 100644
+--- a/src/ld/parsers/macho_relocatable_file.cpp
++++ b/src/ld/parsers/macho_relocatable_file.cpp
+@@ -763,12 +763,12 @@ public:
+ 															{ if ( _hash == 0 ) _hash = sect().contentHash(this, ind); return _hash; }
+ 	virtual bool								canCoalesceWith(const ld::Atom& rhs, const ld::IndirectBindingTable& ind) const 
+ 															{ return sect().canCoalesceWith(this, rhs, ind); }
+-	virtual ld::Fixup::iterator					fixupsBegin() const	{ return &machofile()._fixups[_fixupsStartIndex]; }
+-	virtual ld::Fixup::iterator					fixupsEnd()	const	{ return &machofile()._fixups[_fixupsStartIndex+_fixupsCount]; }
+-	virtual ld::Atom::UnwindInfo::iterator		beginUnwind() const	{ return &machofile()._unwindInfos[_unwindInfoStartIndex]; }
+-	virtual ld::Atom::UnwindInfo::iterator		endUnwind()	const	{ return &machofile()._unwindInfos[_unwindInfoStartIndex+_unwindInfoCount];  }
+-	virtual ld::Atom::LineInfo::iterator		beginLineInfo() const{ return &machofile()._lineInfos[_lineInfoStartIndex]; }
+-	virtual ld::Atom::LineInfo::iterator		endLineInfo() const { return &machofile()._lineInfos[_lineInfoStartIndex+_lineInfoCount];  }
++	virtual ld::Fixup::iterator					fixupsBegin() const	{ return machofile()._fixups.data() + _fixupsStartIndex; }
++	virtual ld::Fixup::iterator					fixupsEnd()	const	{ return machofile()._fixups.data() + _fixupsStartIndex + _fixupsCount; }
++	virtual ld::Atom::UnwindInfo::iterator		beginUnwind() const	{ return machofile()._unwindInfos.data() + _unwindInfoStartIndex; }
++	virtual ld::Atom::UnwindInfo::iterator		endUnwind()	const	{ return machofile()._unwindInfos.data() + _unwindInfoStartIndex + _unwindInfoCount;  }
++	virtual ld::Atom::LineInfo::iterator		beginLineInfo() const{ return machofile()._lineInfos.data() + _lineInfoStartIndex; }
++	virtual ld::Atom::LineInfo::iterator		endLineInfo() const { return machofile()._lineInfos.data() + _lineInfoStartIndex + _lineInfoCount;  }
+ 	virtual void								setFile(const ld::File* f);
+ 
+ private:
+@@ -993,8 +993,8 @@ public:
+ 	virtual uint64_t					size() const		{ return 0; }
+ 	virtual uint64_t					objectAddress() const { return 0; }
+ 	virtual void						copyRawContent(uint8_t buffer[]) const { }
+-	virtual ld::Fixup::iterator			fixupsBegin() const	{ return &((ld::Fixup*)&_fixup)[0]; }
+-	virtual ld::Fixup::iterator			fixupsEnd()	const	{ return &((ld::Fixup*)&_fixup)[1]; }
++	virtual ld::Fixup::iterator			fixupsBegin() const	{ return const_cast<ld::Fixup*>(&_fixup); }
++	virtual ld::Fixup::iterator			fixupsEnd()	const	{ return const_cast<ld::Fixup*>(&_fixup + 1); }
+ 
+ private:
+ 	static ld::Section					_s_section;
+diff --git a/src/ld/passes/branch_island.cpp b/src/ld/passes/branch_island.cpp
+index 22976bc..7d6fc2d 100644
+--- a/src/ld/passes/branch_island.cpp
++++ b/src/ld/passes/branch_island.cpp
+@@ -85,8 +85,8 @@ public:
+ 		OSWriteLittleInt32(buffer, 0, 0x14000000);
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup2)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup2 + 1); }
+ 
+ private:
+ 	const char*								_name;
+@@ -117,8 +117,8 @@ public:
+ 		OSWriteLittleInt32(buffer, 0, 0xEA000000);
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup2)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup2 + 1); }
+ 
+ private:
+ 	const char*								_name;
+@@ -188,8 +188,8 @@ public:
+ 		OSWriteLittleInt32(buffer, 0, 0xf0008000);
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup2)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup2 + 1); }
+ 
+ private:
+ 	const char*								_name;
+@@ -225,8 +225,8 @@ public:
+ 		OSWriteLittleInt16(&buffer[8], 0, 0x4760);		// 	bx		r12
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup5)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup5 + 1); }
+ 
+ private:
+ 	const char*								_name;
+diff --git a/src/ld/passes/branch_shim.cpp b/src/ld/passes/branch_shim.cpp
+index fed4a92..3842f2c 100644
+--- a/src/ld/passes/branch_shim.cpp
++++ b/src/ld/passes/branch_shim.cpp
+@@ -73,8 +73,8 @@ public:
+ 	}
+ 
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const				{ return &((ld::Fixup*)&_fixup4)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const				{ return const_cast<ld::Fixup*>(&_fixup4 + 1); }
+ 
+ private:
+ 	const char*								_name;
+@@ -112,8 +112,8 @@ public:
+ 	}
+ 
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const				{ return &((ld::Fixup*)&_fixup1)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const				{ return const_cast<ld::Fixup*>(&_fixup1 + 1); }
+ 
+ private:
+ 	const char*								_name;
+@@ -153,8 +153,8 @@ public:
+ 		OSWriteLittleInt32(&buffer[12], 0, 0x00000000);	// 	.long target-this		
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const				{ return &((ld::Fixup*)&_fixup4)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const				{ return const_cast<ld::Fixup*>(&_fixup4 + 1); }
+ 
+ private:
+ 	const char*								_name;
+@@ -196,8 +196,8 @@ public:
+ 		OSWriteLittleInt32(&buffer[12], 0, 0);			// 	.long target-this		
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const				{ return &((ld::Fixup*)&_fixup4)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const				{ return const_cast<ld::Fixup*>(&_fixup4 + 1); }
+ 
+ private:
+ 	const char*								_name;
+@@ -232,8 +232,8 @@ public:
+ 		OSWriteLittleInt32(&buffer[ 8], 0, 0);			// 	.long target		
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const				{ return &((ld::Fixup*)&_fixup1)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(const_cast<ld::Fixup*>(&_fixup1)); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const				{ return const_cast<ld::Fixup*>(&_fixup1 + 1); }
+ 
+ private:
+ 	const char*								_name;
+diff --git a/src/ld/passes/code_dedup.cpp b/src/ld/passes/code_dedup.cpp
+index be91432..94f4d73 100644
+--- a/src/ld/passes/code_dedup.cpp
++++ b/src/ld/passes/code_dedup.cpp
+@@ -64,8 +64,8 @@ public:
+ 	virtual uint64_t					size() const		{ return 0; }
+ 	virtual uint64_t					objectAddress() const { return 0; }
+ 	virtual void						copyRawContent(uint8_t buffer[]) const { }
+-	virtual ld::Fixup::iterator			fixupsBegin() const	{ return &((ld::Fixup*)&_fixup)[0]; }
+-	virtual ld::Fixup::iterator			fixupsEnd()	const	{ return &((ld::Fixup*)&_fixup)[1]; }
++    virtual ld::Fixup::iterator			fixupsBegin() const	{ return const_cast<ld::Fixup*>(&_fixup); }
++	virtual ld::Fixup::iterator			fixupsEnd()	const	{ return const_cast<ld::Fixup*>(&_fixup + 1); }
+ 
+ private:
+ 	const ld::Atom*                     _dedupOf;
+diff --git a/src/ld/passes/compact_unwind.cpp b/src/ld/passes/compact_unwind.cpp
+index a7b696d..7082fcc 100644
+--- a/src/ld/passes/compact_unwind.cpp
++++ b/src/ld/passes/compact_unwind.cpp
+@@ -76,8 +76,8 @@ public:
+ 	virtual uint64_t						objectAddress() const			{ return 0; }
+ 	virtual void							copyRawContent(uint8_t buffer[]) const;
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixups[0]; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return (ld::Fixup*)&_fixups[_fixups.size()]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(_fixups.data()); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(_fixups.data() + _fixups.size()); }
+ 
+ private:
+ 	typedef typename A::P						P;
+@@ -1022,8 +1022,8 @@ public:
+ 	virtual uint64_t						objectAddress() const			{ return 0; }
+ 	virtual void							copyRawContent(uint8_t buffer[]) const;
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixups[0]; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return (ld::Fixup*)&_fixups[_fixups.size()]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(_fixups.data()); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(_fixups.data() + _fixups.size()); }
+ 
+ private:
+ 	typedef typename A::P						P;
+diff --git a/src/ld/passes/dtrace_dof.cpp b/src/ld/passes/dtrace_dof.cpp
+index 80e323d..0fbba39 100644
+--- a/src/ld/passes/dtrace_dof.cpp
++++ b/src/ld/passes/dtrace_dof.cpp
+@@ -54,8 +54,8 @@ public:
+ 	virtual void							copyRawContent(uint8_t buffer[]) const
+ 																			{ memcpy(buffer, _content, _size); }
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixups[0]; }
+-	virtual ld::Fixup::iterator				fixupsEnd() const				{ return &_fixups[_fixups.size()]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return _fixups.data(); }
++	virtual ld::Fixup::iterator				fixupsEnd() const				{ return _fixups.data() + _fixups.size(); }
+ 
+ protected:
+ 	friend class File;
+diff --git a/src/ld/passes/got.cpp b/src/ld/passes/got.cpp
+index 8f702f4..92a12f2 100644
+--- a/src/ld/passes/got.cpp
++++ b/src/ld/passes/got.cpp
+@@ -61,7 +61,7 @@ public:
+ 	virtual void							copyRawContent(uint8_t buffer[]) const { }
+ 	virtual void							setScope(Scope)					{ }
+ 	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup)[1]; }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &_fixup + 1; }
+ 
+ private:
+ 	mutable ld::Fixup						_fixup;
+@@ -104,8 +104,8 @@ public:
+ 	virtual uint64_t						objectAddress() const			{ return 0; }
+ 	virtual void							copyRawContent(uint8_t buffer[]) const { }
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup2)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &_fixup2 + 1; }
+ 
+ private:
+ 	mutable ld::Fixup						_fixup1;
+diff --git a/src/ld/passes/inits.cpp b/src/ld/passes/inits.cpp
+index 8123e05..8b06346 100644
+--- a/src/ld/passes/inits.cpp
++++ b/src/ld/passes/inits.cpp
+@@ -57,8 +57,8 @@ public:
+ 	virtual uint64_t						size() const					{ return 4; }
+ 	virtual uint64_t						objectAddress() const			{ return 0; }
+ 	virtual void							copyRawContent(uint8_t buffer[]) const { }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const				{ return &((ld::Fixup*)&_fixup2)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const				{ return const_cast<ld::Fixup*>(&_fixup2 + 1); }
+ 
+ protected:
+ 	mutable ld::Fixup						_fixup1;
+diff --git a/src/ld/passes/objc.cpp b/src/ld/passes/objc.cpp
+index 826b6a3..76ed67a 100644
+--- a/src/ld/passes/objc.cpp
++++ b/src/ld/passes/objc.cpp
+@@ -138,7 +138,7 @@ public:
+ 	virtual void							copyRawContent(uint8_t buffer[]) const { }
+ 	virtual void							setScope(Scope)					{ }
+ 	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup)[1]; }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &_fixup + 1; }
+ 
+ private:
+ 	mutable ld::Fixup						_fixup;
+@@ -173,7 +173,7 @@ public:
+ 	virtual void							copyRawContent(uint8_t buffer[]) const { }
+ 	virtual void							setScope(Scope)					{ }
+ 	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup)[1]; }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &_fixup + 1; }
+ 
+ private:
+ 	mutable ld::Fixup						_fixup;
+@@ -250,8 +250,8 @@ public:
+ 	virtual uint64_t						objectAddress() const			{ return 0; }
+ 	virtual void							setScope(Scope)					{ }
+ 	virtual void							copyRawContent(uint8_t buffer[]) const;
+-	virtual ld::Fixup::iterator				fixupsBegin() const	{ return (ld::Fixup*)&_fixups[0]; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const	{ return (ld::Fixup*)&_fixups[_fixups.size()]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const	{ return const_cast<ld::Fixup*>(_fixups.data()); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const	{ return const_cast<ld::Fixup*>(_fixups.data() + _fixups.size()); }
+ 		
+ 
+ private:	
+@@ -297,8 +297,8 @@ public:
+ 		bzero(buffer, size());
+ 		A::P::setP(*((pint_t*)(buffer)), _protocolCount);
+ 	}
+-	virtual ld::Fixup::iterator				fixupsBegin() const	{ return (ld::Fixup*)&_fixups[0]; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const	{ return (ld::Fixup*)&_fixups[_fixups.size()]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const	{ return const_cast<ld::Fixup*>(_fixups.data()); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const	{ return const_cast<ld::Fixup*>(_fixups.data() + _fixups.size()); }
+ 
+ private:
+ 	typedef typename A::P::uint_t			pint_t;
+@@ -337,8 +337,8 @@ public:
+ 		A::P::E::set32(((uint32_t*)(buffer))[0], 2*sizeof(pint_t)); // sizeof(objc_property)
+ 		A::P::E::set32(((uint32_t*)(buffer))[1], _propertyCount);
+ 	}
+-	virtual ld::Fixup::iterator				fixupsBegin() const	{ return (ld::Fixup*)&_fixups[0]; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const	{ return (ld::Fixup*)&_fixups[_fixups.size()]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const	{ return const_cast<ld::Fixup*>(_fixups.data()); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const	{ return const_cast<ld::Fixup*>(_fixups.data() + _fixups.size()); }
+ 
+ private:
+ 	typedef typename A::P::uint_t			pint_t;
+@@ -381,8 +381,8 @@ public:
+ 	virtual bool						canCoalesceWith(const ld::Atom& rhs, const class ld::IndirectBindingTable& ibt) const
+ 															{ return _atom->canCoalesceWith(rhs,ibt); }
+ 
+-	virtual ld::Fixup::iterator			fixupsBegin() const	{ return (ld::Fixup*)&_fixups[0]; }
+-	virtual ld::Fixup::iterator			fixupsEnd()	const	{ return (ld::Fixup*)&_fixups[_fixups.size()]; }
++	virtual ld::Fixup::iterator			fixupsBegin() const	{ return const_cast<ld::Fixup*>(_fixups.data()); }
++	virtual ld::Fixup::iterator			fixupsEnd()	const	{ return const_cast<ld::Fixup*>(_fixups.data() + _fixups.size()); }
+ 
+ protected:
+ 	void addFixupAtOffset(uint32_t offset, bool isAuthPtr=false);
+diff --git a/src/ld/passes/objc_constants.cpp b/src/ld/passes/objc_constants.cpp
+index 3e99538..0ae2d5d 100644
+--- a/src/ld/passes/objc_constants.cpp
++++ b/src/ld/passes/objc_constants.cpp
+@@ -60,7 +60,7 @@ public:
+     virtual void                            copyRawContent(uint8_t buffer[]) const  { }
+     virtual void                            setScope(Scope)                         { }
+     virtual ld::Fixup::iterator             fixupsBegin() const                     { return &_fixup; }
+-    virtual ld::Fixup::iterator             fixupsEnd()    const                    { return &((ld::Fixup*)&_fixup)[1]; }
++    virtual ld::Fixup::iterator             fixupsEnd()    const                    { return &_fixup + 1; }
+ 
+ private:
+     mutable ld::Fixup                       _fixup;
+diff --git a/src/ld/passes/objc_stubs.cpp b/src/ld/passes/objc_stubs.cpp
+index 79d8643..fd4b24a 100644
+--- a/src/ld/passes/objc_stubs.cpp
++++ b/src/ld/passes/objc_stubs.cpp
+@@ -157,8 +157,8 @@ public:
+     virtual uint64_t                        size() const override;
+     virtual uint64_t                        objectAddress() const override           { return 0; }
+     virtual void                            copyRawContent(uint8_t buffer[]) const override;
+-    virtual ld::Fixup::iterator             fixupsBegin() const override             { return &_fixups.front(); }
+-    virtual ld::Fixup::iterator             fixupsEnd() const override               { return &_fixups.front() + _fixups.size(); }
++    virtual ld::Fixup::iterator             fixupsBegin() const override             { return _fixups.data(); }
++    virtual ld::Fixup::iterator             fixupsEnd() const override               { return _fixups.data() + _fixups.size(); }
+ 
+ private:
+     void                                    addFixups(const ld::Atom* selector, const ld::Atom* msgSend, uint32_t msgSendSlot);
+@@ -300,8 +300,8 @@ public:
+     virtual uint64_t                        size() const override                    { return (_is64 ? 8 : 4); }
+     virtual uint64_t                        objectAddress() const override           { return 0; }
+     virtual void                            copyRawContent(uint8_t buffer[]) const override { }
+-    virtual ld::Fixup::iterator             fixupsBegin() const override             { return &_fixup; }
+-    virtual ld::Fixup::iterator             fixupsEnd() const override               { return &((ld::Fixup*)&_fixup)[1]; }
++    virtual ld::Fixup::iterator             fixupsBegin() const override             { return const_cast<ld::Fixup*>(&_fixup); }
++    virtual ld::Fixup::iterator             fixupsEnd() const override               { return const_cast<ld::Fixup*>(&_fixup + 1); }
+ 
+ private:
+     mutable ld::Fixup                       _fixup;
+@@ -331,8 +331,8 @@ public:
+ 	virtual uint64_t						objectAddress() const			{ return 0; }
+ 	virtual void							copyRawContent(uint8_t buffer[]) const { }
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup1)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup1 + 1); }
+ 
+ private:
+ 	const ld::Atom&							_target;
+@@ -363,8 +363,8 @@ public:
+ 	virtual uint64_t						objectAddress() const			{ return 0; }
+ 	virtual void							copyRawContent(uint8_t buffer[]) const { }
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup2)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup2 + 1); }
+ 
+ private:
+ 	const ld::Atom&							_target;
+diff --git a/src/ld/passes/stubs/stub_arm.hpp b/src/ld/passes/stubs/stub_arm.hpp
+index 85bfd5e..6aee106 100644
+--- a/src/ld/passes/stubs/stub_arm.hpp
++++ b/src/ld/passes/stubs/stub_arm.hpp
+@@ -41,8 +41,8 @@ public:
+ 	virtual uint64_t						objectAddress() const			{ return 0; }
+ 	virtual void							copyRawContent(uint8_t buffer[]) const { }
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup + 1); }
+ 
+ private:
+ 	ld::Fixup								_fixup;
+@@ -111,8 +111,8 @@ public:
+ 		OSWriteLittleInt32(&buffer[32], 0, 0x00000000); // L2: .long _fast_lazy_bind - (helperhelper+28)
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const				{ return &((ld::Fixup*)&_fixup8)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const				{ return const_cast<ld::Fixup*>(&_fixup8 + 1); }
+ 
+ private:
+ 	static ld::Atom* compressedImageCache(ld::passes::stubs::Pass& pass) {
+@@ -163,8 +163,8 @@ public:
+ 		OSWriteLittleInt32(&buffer[8], 0, 0);		   // .long lazy-info-offset
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd() const				{ return &((ld::Fixup*)&_fixup3)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd() const				{ return const_cast<ld::Fixup*>(&_fixup3 + 1); }
+ 
+ private:
+ 	static ld::Atom* helperHelper(ld::passes::stubs::Pass& pass, StubHelperAtom& stub, bool stubToResolver) {
+@@ -216,8 +216,8 @@ public:
+ 		OSWriteLittleInt32(&buffer[32], 0, 0x00000000); // .long foo$lazyptr - helper + 20
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd() const				{ return &((ld::Fixup*)&_fixup5)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd() const				{ return const_cast<ld::Fixup*>(&_fixup5 + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+@@ -261,8 +261,8 @@ public:
+ 	virtual uint64_t						objectAddress() const			{ return 0; }
+ 	virtual void							copyRawContent(uint8_t buffer[]) const { }
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup2)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup2 + 1); }
+ 
+ private:
+ 	static ld::Section& selectSection(bool close, bool stubToGlobalWeakDef, bool stubToResolver, bool usingDataConst) {
+@@ -313,8 +313,8 @@ public:
+ 	virtual uint64_t						objectAddress() const			{ return 0; }
+ 	virtual void							copyRawContent(uint8_t buffer[]) const { }
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup1)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup1 + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+@@ -360,8 +360,8 @@ public:
+ 			OSWriteLittleInt16(&buffer[14], 0, 0x4760);		// 	bx		ip
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup8)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup8 + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+@@ -409,8 +409,8 @@ public:
+ 		OSWriteLittleInt32(&buffer[12], 0, 0x00000000);	// 	L1:  .long L_foo$lazy_ptr
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup4)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup4 + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+@@ -446,8 +446,8 @@ public:
+ 			OSWriteLittleInt32(&buffer[ 4], 0, 0x00000000);	// 	.long   L_foo$lazy_ptr
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+@@ -486,8 +486,8 @@ public:
+ 			OSWriteLittleInt32(&buffer[12], 0, 0x00000000);	// 	.long L_foo$lazy_ptr - (L1$scv + 8)
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup4)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup4 + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+@@ -526,8 +526,8 @@ public:
+ 			OSWriteLittleInt32(&buffer[ 8], 0, 0x00000000);	// 	.long   L_foo$lazy_ptr
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const				{ return &((ld::Fixup*)&_fixup)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const				{ return const_cast<ld::Fixup*>(&_fixup + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+@@ -562,8 +562,8 @@ public:
+ 			OSWriteLittleInt32(&buffer[ 0], 0, 0xE59FF000); // 	ldr	pc, [pc, #foo$lazy_ptr]
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const				{ return &((ld::Fixup*)&_fixup)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const				{ return const_cast<ld::Fixup*>(&_fixup + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+@@ -602,8 +602,8 @@ public:
+ 			OSWriteLittleInt32(&buffer[12], 0, 0x00000000);	// 	.long L_foo$nonlazy_ptr - (L1$scv + 8)
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup4)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup4 + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+diff --git a/src/ld/passes/stubs/stub_arm64.hpp b/src/ld/passes/stubs/stub_arm64.hpp
+index 6fcbcf4..ba29717 100644
+--- a/src/ld/passes/stubs/stub_arm64.hpp
++++ b/src/ld/passes/stubs/stub_arm64.hpp
+@@ -44,8 +44,8 @@ public:
+ 	virtual uint64_t						objectAddress() const			{ return 0; }
+ 	virtual void							copyRawContent(uint8_t buffer[]) const { }
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup + 1); }
+ 
+ private:
+ 	mutable ld::Fixup						_fixup;
+@@ -113,8 +113,8 @@ public:
+ 		OSWriteLittleInt32(&buffer[20], 0, 0xD61F0200); //     BR    X16
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const				{ return &((ld::Fixup*)&_fixup6)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const				{ return const_cast<ld::Fixup*>(&_fixup6 + 1); }
+ 
+ private:
+ 	static ld::Atom* compressedImageCache(ld::passes::stubs::Pass& pass) {
+@@ -164,8 +164,8 @@ public:
+ 		OSWriteLittleInt32(&buffer[8], 0, 0x00000000); // L0: .long 0
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd() const				{ return &((ld::Fixup*)&_fixup3)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd() const				{ return const_cast<ld::Fixup*>(&_fixup3 + 1); }
+ 
+ private:
+ 	static ld::Atom* helperHelper(ld::passes::stubs::Pass& pass, StubHelperAtom& stub, bool stubToResolver) {
+@@ -232,8 +232,8 @@ public:
+ 		OSWriteLittleInt32(&buffer[96], 0, 0xd61f0200); // br	x16
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd() const				{ return &((ld::Fixup*)&_fixup3)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd() const				{ return const_cast<ld::Fixup*>(&_fixup3 + 1); }
+ 
+ private:
+ 
+@@ -277,8 +277,8 @@ public:
+ 	virtual uint64_t						objectAddress() const			{ return 0; }
+ 	virtual void							copyRawContent(uint8_t buffer[]) const { }
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup2)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup2 + 1); }
+ 
+ private:
+ 	static ld::Section& selectSection(bool stubToGlobalWeakDef, bool stubToResolver, bool dataConstUsed) {
+@@ -330,8 +330,8 @@ public:
+ 		OSWriteLittleInt32(&buffer[8], 0, 0xD61F0200); // BR    X16
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup3)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup3 + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+@@ -366,8 +366,8 @@ public:
+ 	virtual uint64_t						objectAddress() const			{ return 0; }
+ 	virtual void							copyRawContent(uint8_t buffer[]) const { }
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup1)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup1 + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+@@ -404,8 +404,8 @@ public:
+ 		OSWriteLittleInt32(&buffer[8], 0, 0xD61F0200); // BR    X16
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup2)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup2 + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+diff --git a/src/ld/passes/stubs/stub_arm64_32.hpp b/src/ld/passes/stubs/stub_arm64_32.hpp
+index 958718c..041ea72 100644
+--- a/src/ld/passes/stubs/stub_arm64_32.hpp
++++ b/src/ld/passes/stubs/stub_arm64_32.hpp
+@@ -48,8 +48,8 @@ public:
+ 	virtual uint64_t						objectAddress() const			{ return 0; }
+ 	virtual void							copyRawContent(uint8_t buffer[]) const { }
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup + 1); }
+ 
+ private:
+ 	mutable ld::Fixup						_fixup;
+@@ -117,8 +117,8 @@ public:
+ 		OSWriteLittleInt32(&buffer[20], 0, 0xD61F0200); //     BR    X16
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const				{ return &((ld::Fixup*)&_fixup6)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const				{ return const_cast<ld::Fixup*>(&_fixup6 + 1); }
+ 
+ private:
+ 	static ld::Atom* compressedImageCache(ld::passes::stubs::Pass& pass) {
+@@ -168,8 +168,8 @@ public:
+ 		OSWriteLittleInt32(&buffer[8], 0, 0x00000000); // L0: .long 0
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd() const				{ return &((ld::Fixup*)&_fixup3)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd() const				{ return const_cast<ld::Fixup*>(&_fixup3 + 1); }
+ 
+ private:
+     static ld::Atom* helperHelper(ld::passes::stubs::Pass& pass, StubHelperAtom& stub, bool stubToResolver) {
+@@ -236,8 +236,8 @@ public:
+ 		OSWriteLittleInt32(&buffer[96], 0, 0xd61f0200); // br	x16
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd() const				{ return &((ld::Fixup*)&_fixup3)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd() const				{ return const_cast<ld::Fixup*>(&_fixup3 + 1); }
+ 
+ private:
+ 
+@@ -280,8 +280,8 @@ public:
+ 	virtual uint64_t						objectAddress() const			{ return 0; }
+ 	virtual void							copyRawContent(uint8_t buffer[]) const { }
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup2)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup2 + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+@@ -320,8 +320,8 @@ public:
+ 		OSWriteLittleInt32(&buffer[8], 0, 0xD61F0200); // BR    X16
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup3)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup3 + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+@@ -356,8 +356,8 @@ public:
+ 	virtual uint64_t						objectAddress() const			{ return 0; }
+ 	virtual void							copyRawContent(uint8_t buffer[]) const { }
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup1)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup1 + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+@@ -394,8 +394,8 @@ public:
+ 		OSWriteLittleInt32(&buffer[8], 0, 0xD61F0200); // BR    X16
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup2)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup2 + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+diff --git a/src/ld/passes/stubs/stub_arm64e.hpp b/src/ld/passes/stubs/stub_arm64e.hpp
+index d7ac04d..e9fb816 100644
+--- a/src/ld/passes/stubs/stub_arm64e.hpp
++++ b/src/ld/passes/stubs/stub_arm64e.hpp
+@@ -76,8 +76,8 @@ public:
+ 	}
+ 
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd() const				{ return &((ld::Fixup*)&_fixup3)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd() const				{ return const_cast<ld::Fixup*>(&_fixup3 + 1); }
+ 
+ private:
+ 
+@@ -118,8 +118,8 @@ public:
+ 	virtual uint64_t						objectAddress() const			{ return 0; }
+ 	virtual void							copyRawContent(uint8_t buffer[]) const { }
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup2)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup2 + 1); }
+ 
+ private:
+ 	static ld::Section& selectSection(bool stubToGlobalWeakDef, bool stubToResolver, bool dataConstUsed) {
+@@ -170,8 +170,8 @@ public:
+ 		OSWriteLittleInt32(&buffer[8], 0, 0xD61F0A1F); // BRAAZ X16
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup3)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup3 + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+@@ -207,8 +207,8 @@ public:
+ 	virtual uint64_t						objectAddress() const			{ return 0; }
+ 	virtual void							copyRawContent(uint8_t buffer[]) const { }
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup2)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup2 + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+@@ -247,8 +247,8 @@ public:
+ 		OSWriteLittleInt32(&buffer[12], 0, 0xD71F0A11); // BRAA  X16, X17
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup2)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup2 + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+diff --git a/src/ld/passes/stubs/stub_arm_classic.hpp b/src/ld/passes/stubs/stub_arm_classic.hpp
+index c7967d7..203e702 100644
+--- a/src/ld/passes/stubs/stub_arm_classic.hpp
++++ b/src/ld/passes/stubs/stub_arm_classic.hpp
+@@ -46,8 +46,8 @@ public:
+ 	virtual uint64_t						objectAddress() const			{ return 0; }
+ 	virtual void							copyRawContent(uint8_t buffer[]) const { }
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup2)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup2 + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+@@ -88,8 +88,8 @@ public:
+ 			OSWriteLittleInt32(&buffer[12], 0, 0x00000000);	// 	.long L_foo$lazy_ptr - (L1$scv + 8)
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup4)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup4 + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+@@ -128,8 +128,8 @@ public:
+ 			OSWriteLittleInt32(&buffer[ 8], 0, 0x00000000);	// 	.long   L_foo$lazy_ptr
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const				{ return &((ld::Fixup*)&_fixup)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const				{ return const_cast<ld::Fixup*>(&_fixup + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+diff --git a/src/ld/passes/stubs/stub_x86.hpp b/src/ld/passes/stubs/stub_x86.hpp
+index 80570e5..65fcc83 100644
+--- a/src/ld/passes/stubs/stub_x86.hpp
++++ b/src/ld/passes/stubs/stub_x86.hpp
+@@ -44,8 +44,8 @@ public:
+ 	virtual uint64_t						objectAddress() const			{ return 0; }
+ 	virtual void							copyRawContent(uint8_t buffer[]) const { }
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup + 1); }
+ 
+ private:
+ 	mutable ld::Fixup						_fixup;
+@@ -115,8 +115,8 @@ public:
+ 			buffer[11] = 0x90;		// nop
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const				{ return &((ld::Fixup*)&_fixup2)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const				{ return const_cast<ld::Fixup*>(&_fixup2 + 1); }
+ 
+ private:
+ 	static ld::Atom* compressedImageCache(ld::passes::stubs::Pass& pass) {
+@@ -169,8 +169,8 @@ public:
+ 			buffer[9]  = 0x00;
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd() const				{ return &((ld::Fixup*)&_fixup3)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd() const				{ return const_cast<ld::Fixup*>(&_fixup3 + 1); }
+ 
+ private:
+ 	static ld::Atom* helperHelper(ld::passes::stubs::Pass& pass, StubHelperAtom& stub, bool stubToResolver) {
+@@ -234,8 +234,8 @@ public:
+ 			buffer[21]  = 0x00;
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd() const				{ return &((ld::Fixup*)&_fixup3)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd() const				{ return const_cast<ld::Fixup*>(&_fixup3 + 1); }
+ 
+ private:
+ 
+@@ -277,8 +277,8 @@ public:
+ 	virtual uint64_t						objectAddress() const			{ return 0; }
+ 	virtual void							copyRawContent(uint8_t buffer[]) const { }
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup2)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup2 + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+@@ -317,8 +317,8 @@ public:
+ 			buffer[5] = 0x00;
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+@@ -353,8 +353,8 @@ public:
+ 	virtual uint64_t						objectAddress() const			{ return 0; }
+ 	virtual void							copyRawContent(uint8_t buffer[]) const { }
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup1)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup1 + 1); }
+ 
+ private:
+ 	const ld::Atom&							_target;
+@@ -402,8 +402,8 @@ public:
+ 			buffer[13] = 0x20;
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup4)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup4 + 1); }
+ 
+ private:
+ 	const ld::Atom&							_target;
+diff --git a/src/ld/passes/stubs/stub_x86_64.hpp b/src/ld/passes/stubs/stub_x86_64.hpp
+index d6489e5..d903853 100644
+--- a/src/ld/passes/stubs/stub_x86_64.hpp
++++ b/src/ld/passes/stubs/stub_x86_64.hpp
+@@ -44,8 +44,8 @@ public:
+ 	virtual uint64_t						objectAddress() const			{ return 0; }
+ 	virtual void							copyRawContent(uint8_t buffer[]) const { }
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup + 1); }
+ 
+ private:
+ 	mutable ld::Fixup						_fixup;
+@@ -124,8 +124,8 @@ public:
+ 		buffer[15] = 0x90;		// nop
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const				{ return &((ld::Fixup*)&_fixup2)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const				{ return const_cast<ld::Fixup*>(&_fixup2 + 1); }
+ 
+ private:
+ 	static ld::Atom* compressedImageCache(ld::passes::stubs::Pass& pass) {
+@@ -178,8 +178,8 @@ public:
+ 			buffer[9]  = 0x00;
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd() const				{ return &((ld::Fixup*)&_fixup3)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd() const				{ return const_cast<ld::Fixup*>(&_fixup3 + 1); }
+ 
+ private:
+ 	static ld::Atom* helperHelper(ld::passes::stubs::Pass& pass, StubHelperAtom& stub, bool stubToResolver) {
+@@ -257,8 +257,8 @@ public:
+ 			buffer[35]  = 0x00;
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd() const				{ return &((ld::Fixup*)&_fixup3)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd() const				{ return const_cast<ld::Fixup*>(&_fixup3 + 1); }
+ 
+ private:
+ 
+@@ -302,8 +302,8 @@ public:
+ 	virtual uint64_t						objectAddress() const			{ return 0; }
+ 	virtual void							copyRawContent(uint8_t buffer[]) const { }
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup2)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup2 + 1); }
+ 
+ private:
+ 	static ld::Section& selectSection(bool stubToGlobalWeakDef, bool stubToResolver, bool dataConstUsed) {
+@@ -355,8 +355,8 @@ public:
+ 			buffer[5] = 0x00;
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+@@ -390,8 +390,8 @@ public:
+ 	virtual uint64_t						objectAddress() const			{ return 0; }
+ 	virtual void							copyRawContent(uint8_t buffer[]) const { }
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return (ld::Fixup*)&_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup1)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup1 + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+@@ -428,8 +428,8 @@ public:
+ 			buffer[5] = 0x00;
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+diff --git a/src/ld/passes/stubs/stub_x86_64_classic.hpp b/src/ld/passes/stubs/stub_x86_64_classic.hpp
+index 057ce61..27dcfe9 100644
+--- a/src/ld/passes/stubs/stub_x86_64_classic.hpp
++++ b/src/ld/passes/stubs/stub_x86_64_classic.hpp
+@@ -62,8 +62,8 @@ public:
+ 			buffer[11] = 0x00;
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd() const				{ return &((ld::Fixup*)&_fixup2)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd() const				{ return const_cast<ld::Fixup*>(&_fixup2 + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+@@ -98,8 +98,8 @@ public:
+ 	virtual uint64_t						objectAddress() const			{ return 0; }
+ 	virtual void							copyRawContent(uint8_t buffer[]) const { }
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup2)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup2 + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+@@ -140,8 +140,8 @@ public:
+ 			buffer[5] = 0x00;
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+diff --git a/src/ld/passes/stubs/stub_x86_classic.hpp b/src/ld/passes/stubs/stub_x86_classic.hpp
+index 481055d..bccc3cc 100644
+--- a/src/ld/passes/stubs/stub_x86_classic.hpp
++++ b/src/ld/passes/stubs/stub_x86_classic.hpp
+@@ -60,8 +60,8 @@ public:
+ 			buffer[9]  = 0x00;
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd() const				{ return &((ld::Fixup*)&_fixup2)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd() const				{ return const_cast<ld::Fixup*>(&_fixup2 + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+@@ -96,8 +96,8 @@ public:
+ 	virtual uint64_t						objectAddress() const			{ return 0; }
+ 	virtual void							copyRawContent(uint8_t buffer[]) const { }
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup1; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup2)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup1); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup2 + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+@@ -138,8 +138,8 @@ public:
+ 			buffer[5] = 0x00;
+ 	}
+ 	virtual void							setScope(Scope)					{ }
+-	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup)[1]; }
++	virtual ld::Fixup::iterator				fixupsBegin() const				{ return const_cast<ld::Fixup*>(&_fixup); }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return const_cast<ld::Fixup*>(&_fixup + 1); }
+ 
+ private:
+ 	const ld::Atom&							_stubTo;
+diff --git a/src/ld/passes/tlvp.cpp b/src/ld/passes/tlvp.cpp
+index 2a163fd..6fa451f 100644
+--- a/src/ld/passes/tlvp.cpp
++++ b/src/ld/passes/tlvp.cpp
+@@ -59,7 +59,7 @@ public:
+ 	virtual void							copyRawContent(uint8_t buffer[]) const { }
+ 	virtual void							setScope(Scope)					{ }
+ 	virtual ld::Fixup::iterator				fixupsBegin() const				{ return &_fixup; }
+-	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &((ld::Fixup*)&_fixup)[1]; }
++	virtual ld::Fixup::iterator				fixupsEnd()	const 				{ return &_fixup + 1; }
+ 
+ private:
+ 	mutable ld::Fixup						_fixup;
+diff --git a/src/mach_o/ExportsTrie.cpp b/src/mach_o/ExportsTrie.cpp
+index 2dd4ed2..0364c2f 100644
+--- a/src/mach_o/ExportsTrie.cpp
++++ b/src/mach_o/ExportsTrie.cpp
+@@ -98,8 +98,8 @@ void GenericTrie::buildTrieBytes(size_t entriesCount, const std::vector<uint8_t>
+     }
+ 
+     // set up trie buffer
+-    _trieStart = &_trieBytes[0];
+-    _trieEnd   = &_trieBytes[_trieBytes.size()];
++    _trieStart = _trieBytes.data();
++    _trieEnd   = _trieBytes.data() + _trieBytes.size();
+ }
+ 
+ Error GenericTrie::Node::addEntry(const WriterEntry& newEntry, const std::vector<uint8_t>& terminalBuffer, std::vector<Node*>& allNodes)
+-- 
+2.42.0
+
diff --git a/pkgs/by-name/ld/ld64/0003-Support-LTO-in-nixpkgs.patch b/pkgs/by-name/ld/ld64/0003-Support-LTO-in-nixpkgs.patch
new file mode 100644
index 000000000000..e299ead5896b
--- /dev/null
+++ b/pkgs/by-name/ld/ld64/0003-Support-LTO-in-nixpkgs.patch
@@ -0,0 +1,48 @@
+From 947b52bec23295878d54ceb9968f7fe9bb5dd784 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Sun, 7 Apr 2024 15:33:36 -0400
+Subject: [PATCH 3/6] Support LTO in nixpkgs
+
+---
+ src/ld/InputFiles.cpp       | 11 ++---------
+ src/ld/parsers/lto_file.cpp |  2 +-
+ 2 files changed, 3 insertions(+), 10 deletions(-)
+
+diff --git a/src/ld/InputFiles.cpp b/src/ld/InputFiles.cpp
+index 427ab09..b8a9870 100644
+--- a/src/ld/InputFiles.cpp
++++ b/src/ld/InputFiles.cpp
+@@ -464,15 +464,8 @@ ld::File* InputFiles::makeFile(const Options::FileInfo& info, bool indirectDylib
+ 			if ( _options.overridePathlibLTO() != NULL ) {
+ 				libLTO = _options.overridePathlibLTO();
+ 			}
+-			else if ( _NSGetExecutablePath(ldPath, &bufSize) != -1 ) {
+-				if ( realpath(ldPath, tmpPath) != NULL ) {
+-					char* lastSlash = strrchr(tmpPath, '/');
+-					if ( lastSlash != NULL )
+-						strcpy(lastSlash, "/../lib/libLTO.dylib");
+-					libLTO = tmpPath;
+-					if ( realpath(tmpPath, libLTOPath) != NULL ) 
+-						libLTO = libLTOPath;
+-				}
++			else {
++				libLTO = "@libllvm@/lib/libLTO.dylib";
+ 			}
+ 			throwf("could not process llvm bitcode object file, because %s could not be loaded", libLTO);
+ 		}
+diff --git a/src/ld/parsers/lto_file.cpp b/src/ld/parsers/lto_file.cpp
+index 5318212..e18e974 100644
+--- a/src/ld/parsers/lto_file.cpp
++++ b/src/ld/parsers/lto_file.cpp
+@@ -1807,7 +1807,7 @@ bool optimize(  const std::vector<const ld::Atom*>&	allAtoms,
+ 
+ }; // namespace lto
+ 
+-static const char *sLTODylib = "@rpath/libLTO.dylib";
++static const char *sLTODylib = "@libllvm@/lib/libLTO.dylib";
+ static std::atomic<bool> sLTOIsLoaded(false);
+ 
+ static void *getHandle() {
+-- 
+2.42.0
+
diff --git a/pkgs/by-name/ld/ld64/0004-Add-libcd_is_blob_a_linker_signature-implementation.patch b/pkgs/by-name/ld/ld64/0004-Add-libcd_is_blob_a_linker_signature-implementation.patch
new file mode 100644
index 000000000000..13c4f31dc908
--- /dev/null
+++ b/pkgs/by-name/ld/ld64/0004-Add-libcd_is_blob_a_linker_signature-implementation.patch
@@ -0,0 +1,113 @@
+From b60c84e0645a4ab20a97aa0350964a469c90c884 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Mon, 8 Apr 2024 22:42:40 -0400
+Subject: [PATCH 4/6] Add libcd_is_blob_a_linker_signature implementation
+
+---
+ compat/libcodedirectory.c | 74 +++++++++++++++++++++++++++++++++++++++
+ src/ld/libcodedirectory.h |  8 +++++
+ 2 files changed, 82 insertions(+)
+ create mode 100644 compat/libcodedirectory.c
+
+diff --git a/compat/libcodedirectory.c b/compat/libcodedirectory.c
+new file mode 100644
+index 0000000..e584dfc
+--- /dev/null
++++ b/compat/libcodedirectory.c
+@@ -0,0 +1,74 @@
++// SPDX-License-Identifier: APSL-2.0
++// libcd_is_blob_a_linker_signature implementation written by Randy Eckenrode © 2024
++
++#include <libcodedirectory.h>
++
++#include <stdbool.h>
++
++// References:
++// - https://forums.developer.apple.com/forums/thread/702351
++// - https://redmaple.tech/blogs/macho-files/#codedirectory-blob
++
++static inline uint32_t read32be(const uint8_t* data)
++{
++    return (data[0] << 24) + (data[1] << 16) + (data[2] << 8) + data[3];
++}
++
++static inline bool is_embedded_signature(uint32_t magic) {
++    switch (magic) {
++    case CSMAGIC_EMBEDDED_SIGNATURE:
++    case CSMAGIC_EMBEDDED_SIGNATURE_OLD:
++        return true;
++    default:
++        return false;
++    }
++}
++
++static inline const uint8_t* find_code_directory(const uint8_t* data, size_t size) {
++    const uint8_t* index_ptr = data + offsetof(CS_SuperBlob, index);
++    
++    // There also needs to space for the actual blobs, but there must be at least enough space
++    // for the blob indexes. If there’s not, then something’s wrong, and the blob is invalid.
++    uint32_t count = read32be(data + offsetof(CS_SuperBlob, count));
++    if (count > ((data + size) - index_ptr) / sizeof(CS_BlobIndex)) {
++        return NULL;
++    }
++
++    for (uint32_t n = 0; n < count; ++n) {
++        const uint8_t* current_index_ptr = index_ptr + n * sizeof(CS_BlobIndex);
++        uint32_t type = read32be(current_index_ptr + offsetof(CS_BlobIndex, type));
++        if (type == CSSLOT_CODEDIRECTORY) {
++            uint32_t offset = read32be(current_index_ptr + offsetof(CS_BlobIndex, offset));
++            if (offset > size - sizeof(CS_CodeDirectory)) {
++                return NULL;
++            } else {
++                return data + offset;
++            }
++        }
++    }
++    return NULL;
++}
++
++enum libcd_signature_query_ret
++libcd_is_blob_a_linker_signature(const uint8_t* data, size_t size, int* linker_signed)
++{
++    if (size < sizeof(CS_SuperBlob) + sizeof(CS_BlobIndex) + sizeof(CS_CodeDirectory)) {
++        return LIBCD_SIGNATURE_QUERY_INVALID_ARGUMENT;
++    }
++
++    if (!is_embedded_signature(read32be(data + offsetof(CS_SuperBlob, magic)))) {
++        return LIBCD_SIGNATURE_QUERY_NOT_A_SIGNATURE;
++    }
++
++    const uint8_t* cd = find_code_directory(data, size);
++    if (!cd) {
++        return LIBCD_SIGNATURE_QUERY_INVALID_ARGUMENT;
++    }
++
++    uint32_t flags = read32be(cd + offsetof(CS_CodeDirectory, flags));
++    if ((flags & CS_LINKER_SIGNED) == CS_LINKER_SIGNED) {
++        *linker_signed = 1;
++    }
++
++    return LIBCD_SIGNATURE_QUERY_SUCCESS;
++}
+diff --git a/src/ld/libcodedirectory.h b/src/ld/libcodedirectory.h
+index 0e989a9..7532648 100644
+--- a/src/ld/libcodedirectory.h
++++ b/src/ld/libcodedirectory.h
+@@ -116,6 +116,14 @@ enum libcd_set_linkage_ret {
+ 
+ enum libcd_set_linkage_ret libcd_set_linkage(libcd *s, int linkage_hash_type, uint8_t *linkage_hash);
+ 
++enum libcd_signature_query_ret {
++    LIBCD_SIGNATURE_QUERY_SUCCESS,
++    LIBCD_SIGNATURE_QUERY_INVALID_ARGUMENT,
++    LIBCD_SIGNATURE_QUERY_NOT_A_SIGNATURE,
++};
++
++enum libcd_signature_query_ret libcd_is_blob_a_linker_signature(const uint8_t* data, size_t size, int* linker_signed);
++
+ __END_DECLS
+ 
+ #endif // H_LIBCODEDIRECTORY
+-- 
+2.42.0
+
diff --git a/pkgs/by-name/ld/ld64/0005-Add-OpenSSL-based-CoreCrypto-digest-functions.patch b/pkgs/by-name/ld/ld64/0005-Add-OpenSSL-based-CoreCrypto-digest-functions.patch
new file mode 100644
index 000000000000..c3a3c1ef8449
--- /dev/null
+++ b/pkgs/by-name/ld/ld64/0005-Add-OpenSSL-based-CoreCrypto-digest-functions.patch
@@ -0,0 +1,311 @@
+From a1bd7937a1a9d56c62bfaae7ae62842cd2c92c5d Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Tue, 9 Apr 2024 19:28:17 -0400
+Subject: [PATCH 5/6] Add OpenSSL-based CoreCrypto digest functions
+
+---
+ compat/CommonCrypto/CommonDigest.h    |  6 +++
+ compat/CommonCrypto/CommonDigestSPI.c | 21 +++++++++++
+ compat/CommonCrypto/CommonDigestSPI.h | 14 +++++++
+ compat/corecrypto/api_defines.h       | 10 +++++
+ compat/corecrypto/ccdigest.c          | 53 +++++++++++++++++++++++++++
+ compat/corecrypto/ccdigest.h          | 27 ++++++++++++++
+ compat/corecrypto/ccdigest_private.h  | 19 ++++++++++
+ compat/corecrypto/ccsha1.c            | 22 +++++++++++
+ compat/corecrypto/ccsha1.h            |  9 +++++
+ compat/corecrypto/ccsha2.c            | 22 +++++++++++
+ compat/corecrypto/ccsha2.h            |  9 +++++
+ 11 files changed, 212 insertions(+)
+ create mode 100644 compat/CommonCrypto/CommonDigest.h
+ create mode 100644 compat/CommonCrypto/CommonDigestSPI.c
+ create mode 100644 compat/CommonCrypto/CommonDigestSPI.h
+ create mode 100644 compat/corecrypto/api_defines.h
+ create mode 100644 compat/corecrypto/ccdigest.c
+ create mode 100644 compat/corecrypto/ccdigest.h
+ create mode 100644 compat/corecrypto/ccdigest_private.h
+ create mode 100644 compat/corecrypto/ccsha1.c
+ create mode 100644 compat/corecrypto/ccsha1.h
+ create mode 100644 compat/corecrypto/ccsha2.c
+ create mode 100644 compat/corecrypto/ccsha2.h
+
+diff --git a/compat/CommonCrypto/CommonDigest.h b/compat/CommonCrypto/CommonDigest.h
+new file mode 100644
+index 0000000..a60eba7
+--- /dev/null
++++ b/compat/CommonCrypto/CommonDigest.h
+@@ -0,0 +1,6 @@
++// SPDX-License-Identifier: APSL-2.0
++// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
++
++#pragma once
++
++#define CCSHA256_OUTPUT_SIZE 32
+diff --git a/compat/CommonCrypto/CommonDigestSPI.c b/compat/CommonCrypto/CommonDigestSPI.c
+new file mode 100644
+index 0000000..41269fc
+--- /dev/null
++++ b/compat/CommonCrypto/CommonDigestSPI.c
+@@ -0,0 +1,21 @@
++// SPDX-License-Identifier: APSL-2.0
++// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
++
++#include "CommonDigestSPI.h"
++
++#include <stdlib.h>
++#include <string.h>
++
++#include <corecrypto/ccsha2.h>
++
++void CCDigest(int type, const uint8_t* bytes, size_t count, uint8_t* digest) {
++    if (type != kCCDigestSHA256) {
++        abort();
++    }
++    const struct ccdigest_info* di = ccsha256_di();
++
++    ccdigest_di_decl(_di, ctx);
++    ccdigest_init(di, ctx);
++    ccdigest_update(di, ctx, count, bytes);
++    ccdigest_final(di, ctx, digest);
++}
+diff --git a/compat/CommonCrypto/CommonDigestSPI.h b/compat/CommonCrypto/CommonDigestSPI.h
+new file mode 100644
+index 0000000..172742a
+--- /dev/null
++++ b/compat/CommonCrypto/CommonDigestSPI.h
+@@ -0,0 +1,14 @@
++// SPDX-License-Identifier: APSL-2.0
++// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
++
++#pragma once
++
++#include <stdint.h>
++
++#include <corecrypto/ccdigest.h>
++#include <cs_blobs.h>
++
++
++#define kCCDigestSHA256 10
++
++EXTERN_C void CCDigest(int type, const uint8_t* bytes, size_t count, uint8_t* digest);
+diff --git a/compat/corecrypto/api_defines.h b/compat/corecrypto/api_defines.h
+new file mode 100644
+index 0000000..13d1e7a
+--- /dev/null
++++ b/compat/corecrypto/api_defines.h
+@@ -0,0 +1,10 @@
++// SPDX-License-Identifier: APSL-2.0
++// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
++
++#pragma once
++
++#ifdef __cplusplus
++#define EXTERN_C extern "C"
++#else
++#define EXTERN_C
++#endif
+diff --git a/compat/corecrypto/ccdigest.c b/compat/corecrypto/ccdigest.c
+new file mode 100644
+index 0000000..e29dcb8
+--- /dev/null
++++ b/compat/corecrypto/ccdigest.c
+@@ -0,0 +1,53 @@
++// SPDX-License-Identifier: APSL-2.0
++// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
++
++#include "ccdigest.h"
++#include "ccdigest_private.h"
++
++#include <stdlib.h>
++
++#include <openssl/err.h>
++
++
++struct ccdigest_context* _ccdigest_context_new(void)
++{
++    struct ccdigest_context* ctx = malloc(sizeof(struct ccdigest_context));
++    ctx->context = EVP_MD_CTX_new();
++    return ctx;
++}
++
++struct ccdigest_info* _ccdigest_newprovider(const char* name)
++{
++    struct ccdigest_info* di = malloc(sizeof(struct ccdigest_info));
++    di->provider = EVP_MD_fetch(NULL, name, NULL);
++    return di;
++}
++
++void ccdigest_init(const struct ccdigest_info* di, struct ccdigest_context* ctx)
++{
++    if (!EVP_DigestInit_ex2(ctx->context, di->provider, NULL)) {
++        ERR_print_errors_fp(stderr);
++        abort();
++    }
++}
++
++void ccdigest_update(
++    const struct ccdigest_info* _di,
++    struct ccdigest_context* ctx,
++    size_t count,
++    const void* bytes
++)
++{
++    if (!EVP_DigestUpdate(ctx->context, bytes, count)) {
++        ERR_print_errors_fp(stderr);
++        abort();
++    }
++}
++
++void ccdigest_final(const struct ccdigest_info* _di, struct ccdigest_context* ctx, uint8_t* digest)
++{
++    if (!EVP_DigestFinal_ex(ctx->context, digest, NULL)) {
++        ERR_print_errors_fp(stderr);
++        abort();
++    }
++}
+diff --git a/compat/corecrypto/ccdigest.h b/compat/corecrypto/ccdigest.h
+new file mode 100644
+index 0000000..9af2394
+--- /dev/null
++++ b/compat/corecrypto/ccdigest.h
+@@ -0,0 +1,27 @@
++// SPDX-License-Identifier: APSL-2.0
++// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
++
++#pragma once
++
++#include <stddef.h>
++#include <stdint.h>
++
++#include "api_defines.h"
++
++
++struct ccdigest_info;
++struct ccdigest_context;
++
++EXTERN_C struct ccdigest_context* _ccdigest_context_new(void);
++
++#define ccdigest_di_decl(_di, ctxvar) \
++    struct ccdigest_context* (ctxvar) = _ccdigest_context_new()
++
++EXTERN_C void ccdigest_init(const struct ccdigest_info* di, struct ccdigest_context* ctx);
++EXTERN_C void ccdigest_update(
++    const struct ccdigest_info* _di,
++    struct ccdigest_context* ctx,
++    size_t count,
++    const void* bytes
++);
++EXTERN_C void ccdigest_final(const struct ccdigest_info* _di, struct ccdigest_context* ctx, uint8_t* digest);
+diff --git a/compat/corecrypto/ccdigest_private.h b/compat/corecrypto/ccdigest_private.h
+new file mode 100644
+index 0000000..0ea9759
+--- /dev/null
++++ b/compat/corecrypto/ccdigest_private.h
+@@ -0,0 +1,19 @@
++// SPDX-License-Identifier: APSL-2.0
++// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
++
++#pragma once
++
++#include "api_defines.h"
++
++#include <openssl/evp.h>
++
++
++struct ccdigest_info {
++    EVP_MD* provider;
++};
++
++struct ccdigest_context {
++    EVP_MD_CTX* context;
++};
++
++EXTERN_C struct ccdigest_info* _ccdigest_newprovider(const char* name);
+diff --git a/compat/corecrypto/ccsha1.c b/compat/corecrypto/ccsha1.c
+new file mode 100644
+index 0000000..e02b2b6
+--- /dev/null
++++ b/compat/corecrypto/ccsha1.c
+@@ -0,0 +1,22 @@
++// SPDX-License-Identifier: APSL-2.0
++// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
++
++#include "ccsha1.h"
++
++#include <assert.h>
++
++#include <cs_blobs.h>
++
++#include "ccdigest_private.h"
++
++
++static struct ccdigest_info* di = NULL;
++
++const struct ccdigest_info* ccsha1_di(void)
++{
++    if (!di) {
++        di = _ccdigest_newprovider("SHA-1");
++        assert(EVP_MD_get_size(di->provider) == CS_SHA1_LEN);
++    }
++    return di;
++}
+diff --git a/compat/corecrypto/ccsha1.h b/compat/corecrypto/ccsha1.h
+new file mode 100644
+index 0000000..8e3f85f
+--- /dev/null
++++ b/compat/corecrypto/ccsha1.h
+@@ -0,0 +1,9 @@
++// SPDX-License-Identifier: APSL-2.0
++// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
++
++#pragma once
++
++#include <corecrypto/ccdigest.h>
++
++
++EXTERN_C const struct ccdigest_info* ccsha1_di(void);
+diff --git a/compat/corecrypto/ccsha2.c b/compat/corecrypto/ccsha2.c
+new file mode 100644
+index 0000000..6504503
+--- /dev/null
++++ b/compat/corecrypto/ccsha2.c
+@@ -0,0 +1,22 @@
++// SPDX-License-Identifier: APSL-2.0
++// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
++
++#include "ccsha2.h"
++
++#include <assert.h>
++
++#include <cs_blobs.h>
++
++#include "ccdigest_private.h"
++
++
++static struct ccdigest_info* di = NULL;
++
++const struct ccdigest_info* ccsha256_di(void)
++{
++    if (!di) {
++        di = _ccdigest_newprovider("SHA-256");
++        assert(EVP_MD_get_size(di->provider) == CS_SHA256_LEN);
++    }
++    return di;
++}
+diff --git a/compat/corecrypto/ccsha2.h b/compat/corecrypto/ccsha2.h
+new file mode 100644
+index 0000000..9f30e03
+--- /dev/null
++++ b/compat/corecrypto/ccsha2.h
+@@ -0,0 +1,9 @@
++// SPDX-License-Identifier: APSL-2.0
++// CoreCrypto compatibility shims written by Randy Eckenrode © 2024
++
++#pragma once
++
++#include <corecrypto/ccdigest.h>
++
++
++EXTERN_C const struct ccdigest_info* ccsha256_di(void);
+-- 
+2.42.0
+
diff --git a/pkgs/by-name/ld/ld64/0006-Disable-searching-in-standard-library-locations.patch b/pkgs/by-name/ld/ld64/0006-Disable-searching-in-standard-library-locations.patch
new file mode 100644
index 000000000000..3199a87995ee
--- /dev/null
+++ b/pkgs/by-name/ld/ld64/0006-Disable-searching-in-standard-library-locations.patch
@@ -0,0 +1,25 @@
+From 2a306d89c06bcbbf009464448cea427795921e10 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Thu, 11 Apr 2024 23:13:29 -0400
+Subject: [PATCH 6/6] Disable searching in standard library locations
+
+---
+ src/ld/Options.cpp | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/ld/Options.cpp b/src/ld/Options.cpp
+index 67a9f53..611b583 100644
+--- a/src/ld/Options.cpp
++++ b/src/ld/Options.cpp
+@@ -4320,7 +4320,7 @@ bool Options::shouldUseBuildVersion(ld::Platform plat, uint32_t minOSvers) const
+ 
+ void Options::buildSearchPaths(int argc, const char* argv[])
+ {
+-	bool addStandardLibraryDirectories = true;
++	bool addStandardLibraryDirectories = false;
+ 	ld::Platform platform = ld::Platform::unknown;
+ 	std::vector<const char*> libraryPaths;
+ 	std::vector<const char*> frameworkPaths;
+-- 
+2.42.0
+
diff --git a/pkgs/by-name/ld/ld64/gen_compile_stubs.py b/pkgs/by-name/ld/ld64/gen_compile_stubs.py
new file mode 100644
index 000000000000..30fe30789a10
--- /dev/null
+++ b/pkgs/by-name/ld/ld64/gen_compile_stubs.py
@@ -0,0 +1,8 @@
+#!/usr/bin/env python
+import sys
+from pathlib import Path
+
+byteseq = (str(int(x)) for x in Path(sys.argv[1]).read_bytes())
+
+print("#pragma once")
+print(f"static const char compile_stubs[] = {{ {', '.join(byteseq)} }};")
diff --git a/pkgs/by-name/ld/ld64/meson.build b/pkgs/by-name/ld/ld64/meson.build
new file mode 100644
index 000000000000..3000b50fb861
--- /dev/null
+++ b/pkgs/by-name/ld/ld64/meson.build
@@ -0,0 +1,248 @@
+# Build settings based on the upstream Xcode project.
+# See: https://github.com/apple-oss-distributions/ld64/blob/main/ld64.xcodeproj/project.pbxproj
+
+# Project settings
+project(
+    'ld64',
+    'c', 'cpp',
+    version : '@version@',
+    default_options : {'cpp_std': 'c++20'}
+)
+
+fs = import('fs')
+
+# Dependencies
+cc = meson.get_compiler('c')
+cxx = meson.get_compiler('cpp')
+python = find_program('python3')
+
+libtapi = cxx.find_library('tapi')
+openssl = dependency('openssl', version : '>=3.0')
+xar = cc.find_library('xar')
+
+
+# Feature tests
+
+# macOS 10.12 does not support `DISPATCH_APPLY_AUTO`. Fortunately, `DISPATCH_APPLY_CURRENT_ROOT_QUEUE` has the
+# same value and was repurposed in subsequent releases as `DISPATCH_APPLY_AUTO`.
+dispatch_apply_auto_test = '''
+#include <dispatch/dispatch.h>
+int main(int argc, char* argv[]) {
+    dispatch_queue_t queue = DISPATCH_APPLY_AUTO;
+    return 0;
+}
+'''
+if not cc.compiles(
+    dispatch_apply_auto_test,
+    args : '-Wno-unused-command-line-argument',
+    name : 'supports DISPATCH_APPLY_AUTO'
+)
+    add_project_arguments(
+        '-include', 'dispatch/private.h',
+        '-DDISPATCH_APPLY_AUTO=DISPATCH_APPLY_CURRENT_ROOT_QUEUE',
+        language: ['c', 'cpp']
+    )
+endif
+
+# The return type of `dispatch_get_global_queue` was changed in 10.14.
+# Use the older type if the SDK does not support it.
+dispatch_queue_global_test = '''
+#include <dispatch/dispatch.h>
+int main(int argc, char* argv[]) {
+    dispatch_queue_global_t queue = dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0);
+    return 0;
+}
+'''
+if not cc.compiles(
+    dispatch_queue_global_test,
+    args : '-Wno-unused-command-line-argument',
+    name : 'supports dispatch_queue_global_t'
+)
+    add_project_arguments('-Ddispatch_queue_global_t=dispatch_queue_t', language : ['c', 'cpp'])
+endif
+
+
+# Generated files
+
+compile_stubs_h = custom_target(
+    'compile_stubs.h',
+    capture : true,
+    command : [python, '@INPUT0@', '@INPUT1@'],
+    input : ['gen_compile_stubs.py', 'compile_stubs'],
+    output : ['compile_stubs.h']
+)
+
+configure_h = custom_target(
+    'configure_h',
+    command : ['bash', '@INPUT@'],
+    env : {
+        'DERIVED_FILE_DIR' : meson.current_build_dir(),
+        'RC_ProjectSourceVersion': '@version@'
+    },
+    input : ['src/create_configure'],
+    output : ['configure.h']
+)
+
+incdirs = include_directories(
+    'compat',
+    'include',
+    'src/abstraction',
+    'src/ld',
+    'src/ld/code-sign-blobs',
+    'src/ld/parsers',
+    'src/ld/passes',
+    'src/mach_o',
+)
+
+# Dynamic libraries
+libcodedirectory = library(
+    'codedirectory',
+    dependencies : [openssl],
+    include_directories : incdirs,
+    install : true,
+    sources : [
+        'compat/corecrypto/ccdigest.c',
+        'compat/corecrypto/ccsha1.c',
+        'compat/corecrypto/ccsha2.c',
+        'compat/libcodedirectory.c',
+        'src/ld/libcodedirectory.c'
+    ],
+    soversion : 1,
+)
+install_headers(
+    'src/ld/cs_blobs.h',
+    'src/ld/libcodedirectory.h',
+)
+
+
+# Static libraries
+libprunetrie = static_library(
+    'prunetrie',
+    include_directories : incdirs,
+    install : true,
+    override_options : {'b_lto': false},
+    sources : [
+        'src/mach_o/Error.cpp',
+        'src/mach_o/ExportsTrie.cpp',
+        'src/other/PruneTrie.cpp'
+    ]
+)
+install_headers(
+    'src/other/prune_trie.h',
+    subdir : 'mach-o'
+)
+
+
+# Binaries
+ld64 = executable(
+    '@targetPrefix@ld',
+    c_args : ['-DPRIVATE'],
+    cpp_args : ['-DPRIVATE'],
+    dependencies : [libtapi, openssl, xar],
+    include_directories : incdirs,
+    install : true,
+    link_args : [
+        '-Wl,-exported_symbol,__mh_execute_header',
+        '-Wl,-stack_size,0x10000000',
+        '-Wl,-client_name,ld'
+    ],
+    link_with : [libcodedirectory],
+    sources : [
+        compile_stubs_h,
+        configure_h,
+        'compat/CommonCrypto/CommonDigestSPI.c',
+        'compat/corecrypto/ccdigest.c',
+        'compat/corecrypto/ccsha1.c',
+        'compat/corecrypto/ccsha2.c',
+        'src/ld/FatFile.cpp',
+        'src/ld/InputFiles.cpp',
+        'src/ld/Mangling.cpp',
+        'src/ld/Options.cpp',
+        'src/ld/OutputFile.cpp',
+        'src/ld/PlatformSupport.cpp',
+        'src/ld/Resolver.cpp',
+        'src/ld/ResponseFiles.cpp',
+        'src/ld/Snapshot.cpp',
+        'src/ld/SymbolTable.cpp',
+        'src/ld/code-sign-blobs/blob.cpp',
+        'src/ld/code-sign-blobs/blob.h',
+        'src/ld/debugline.c',
+        'src/ld/ld.cpp',
+        'src/ld/parsers/archive_file.cpp',
+        'src/ld/parsers/generic_dylib_file.cpp',
+        'src/ld/parsers/lto_file.cpp',
+        'src/ld/parsers/macho_dylib_file.cpp',
+        'src/ld/parsers/macho_relocatable_file.cpp',
+        'src/ld/parsers/opaque_section_file.cpp',
+        'src/ld/parsers/textstub_dylib_file.cpp',
+        'src/ld/passes/bitcode_bundle.cpp',
+        'src/ld/passes/branch_island.cpp',
+        'src/ld/passes/branch_shim.cpp',
+        'src/ld/passes/code_dedup.cpp',
+        'src/ld/passes/compact_unwind.cpp',
+        'src/ld/passes/dtrace_dof.cpp',
+        'src/ld/passes/dylibs.cpp',
+        'src/ld/passes/got.cpp',
+        'src/ld/passes/huge.cpp',
+        'src/ld/passes/inits.cpp',
+        'src/ld/passes/objc.cpp',
+        'src/ld/passes/objc_constants.cpp',
+        'src/ld/passes/objc_stubs.cpp',
+        'src/ld/passes/order.cpp',
+        'src/ld/passes/stubs/stubs.cpp',
+        'src/ld/passes/thread_starts.cpp',
+        'src/ld/passes/tlvp.cpp',
+        'src/mach_o/Error.cpp',
+        'src/mach_o/ExportsTrie.cpp',
+    ]
+)
+install_man(
+    'doc/man/man1/ld-classic.1'
+)
+
+# Extra tools
+dwarfdump = executable(
+    '@targetPrefix@unwinddump',
+    include_directories : incdirs,
+    install : true,
+    sources : [
+        configure_h,
+        'src/other/UnwindDump.cpp'
+    ]
+)
+install_man(
+    'doc/man/man1/unwinddump.1'
+)
+
+machocheck = executable(
+    '@targetPrefix@machocheck',
+    include_directories : incdirs,
+    install : true,
+    sources : [
+        configure_h,
+        'src/other/machochecker.cpp'
+    ]
+)
+
+objectdump = executable(
+    '@targetPrefix@ObjectDump',
+    include_directories : incdirs,
+    install : true,
+    sources : [
+        configure_h,
+        'src/ld/PlatformSupport.cpp',
+        'src/ld/debugline.c',
+        'src/ld/parsers/macho_relocatable_file.cpp',
+        'src/other/ObjectDump.cpp'
+    ]
+)
+
+objcimageinfo = executable(
+    '@targetPrefix@objcimageinfo',
+    include_directories : incdirs,
+    install : true,
+    sources : [
+        configure_h,
+        'src/other/objcimageinfo.cpp'
+    ]
+)
diff --git a/pkgs/by-name/ld/ld64/package.nix b/pkgs/by-name/ld/ld64/package.nix
new file mode 100644
index 000000000000..dfb96e5acc7e
--- /dev/null
+++ b/pkgs/by-name/ld/ld64/package.nix
@@ -0,0 +1,183 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  darwin,
+  libtapi,
+  libunwind,
+  llvm,
+  llvmPackages,
+  meson,
+  ninja,
+  openssl,
+  pkg-config,
+  python3,
+  swiftPackages,
+  xar,
+  gitUpdater,
+}:
+
+let
+  # The targetPrefix is prepended to binary names to allow multiple binuntils on the PATH to both be usable.
+  targetPrefix = lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform) "${stdenv.targetPlatform.config}-";
+
+  # ld64 needs CrashReporterClient.h, which is hard to find, but WebKit2 has it.
+  # Fetch it directly because the Darwin stdenv bootstrap can’t depend on fetchgit.
+  crashreporter_h = fetchurl {
+    url = "https://raw.githubusercontent.com/apple-oss-distributions/WebKit2/WebKit2-7605.1.33.0.2/Platform/spi/Cocoa/CrashReporterClientSPI.h";
+    hash = "sha256-0ybVcwHuGEdThv0PPjYQc3SW0YVOyrM3/L9zG/l1Vtk=";
+  };
+  # First version with all the required definitions
+  xnu = fetchFromGitHub {
+    name = "xnu-src";
+    owner = "apple-oss-distributions";
+    repo = "xnu";
+    rev = "xnu-6153.11.26";
+    hash = "sha256-dcnGcp7bIjQxeAn5pXt+mHSYEXb2Ad9Smhd/WUG4kb4=";
+  };
+  # Avoid pulling in all of Swift just to build libdispatch
+  libdispatch = swiftPackages.Dispatch.override { useSwift = false; };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ld64";
+  version = "951.9";
+
+  outputs = [
+    "out"
+    "dev"
+    "lib"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "apple-oss-distributions";
+    repo = "ld64";
+    rev = "ld64-${finalAttrs.version}";
+    hash = "sha256-hLkfqgBwVPlO4gfriYOawTO5E1zSD63ZcNetm1E5I70";
+  };
+
+  sourceRoot = "source";
+
+  postUnpack = ''
+    unpackFile '${xnu}'
+  '';
+
+  patches = [
+    # Use std::atomic for atomics.
+    ./0001-Use-std-atomics-and-std-mutex.patch
+    # `&vec[0]` is UB if the vector is empty. vec.data() is a safe replacement as long as
+    # the pointer is not dereferenced.
+    ./0002-Avoid-UB-when-std-vector-is-empty.patch
+    # ld64 assumes the default libLTO.dylib can be found relative to its bindir, which is
+    # not the case in nixpkgs. Override it to default to `stdenv.cc`’s libLTO.dylib.
+    ./0003-Support-LTO-in-nixpkgs.patch
+    # Add implementation of missing function required for code directory support.
+    ./0004-Add-libcd_is_blob_a_linker_signature-implementation.patch
+    # Add OpenSSL implementation of CoreCrypto digest functions
+    ./0005-Add-OpenSSL-based-CoreCrypto-digest-functions.patch
+    # ld64 will search `/usr/lib`, `/Library/Frameworks`, etc by default. Disable that.
+    ./0006-Disable-searching-in-standard-library-locations.patch
+  ];
+
+  postPatch = ''
+    substitute ${./meson.build} meson.build \
+      --subst-var-by targetPrefix '${targetPrefix}' \
+      --subst-var version
+
+    # Copy headers for certain private APIs
+    mkdir -p include
+    substitute ${crashreporter_h} include/CrashReporterClient.h \
+      --replace-fail 'USE(APPLE_INTERNAL_SDK)' '0'
+
+    # Copy from the source so the headers can be used on Linux and x86_64-darwin
+    mkdir -p include/System
+    for dir in arm i386 machine; do
+      cp -r ../xnu-src/osfmk/$dir include/System/$dir
+    done
+    mkdir -p include/sys
+    cp ../xnu-src/bsd/sys/commpage.h include/sys
+
+    # Match the version format used by upstream.
+    sed -i src/ld/Options.cpp \
+      -e '1iconst char ld_classicVersionString[] = "@(#)PROGRAM:ld PROJECT:ld64-${finalAttrs.version}\\n";'
+
+    # Instead of messing around with trying to extract and run the script from the Xcode project,
+    # just use our own Python script to generate `compile_stubs.h`
+    cp ${./gen_compile_stubs.py} gen_compile_stubs.py
+
+    # Enable LTO support using LLVM’s libLTO.dylib by default.
+    substituteInPlace src/ld/InputFiles.cpp \
+      --subst-var-by libllvm '${lib.getLib llvm}'
+    substituteInPlace src/ld/parsers/lto_file.cpp \
+      --subst-var-by libllvm '${lib.getLib llvm}'
+
+    # Use portable includes
+    substituteInPlace src/ld/code-sign-blobs/endian.h \
+      --replace-fail '#include <machine/endian.h>' '#include <sys/types.h>'
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    python3
+  ];
+
+  buildInputs = [
+    libtapi
+    llvm
+    libunwind
+    openssl
+    xar
+  ] ++ lib.optionals stdenv.isDarwin [ darwin.dyld ] ++ lib.optionals stdenv.isLinux [ libdispatch ];
+
+  mesonBuildType = "release";
+
+  mesonFlags = [
+    (lib.mesonOption "b_ndebug" "if-release")
+    (lib.mesonOption "default_library" (if stdenv.hostPlatform.isStatic then "static" else "shared"))
+    (lib.mesonBool "b_lto" true)
+  ];
+
+  # ld64 has a test suite, but many of the tests fail (even with ld from Xcode). Instead
+  # of running the test suite, rebuild ld64 using itself to link itself as a check.
+  preConfigure = lib.optionalString finalAttrs.doCheck ''
+    pushd . > /dev/null
+
+    meson setup build-bootstrap -Db_lto=false --buildtype=''${mesonBuildType:-plain}
+
+    cd build-bootstrap
+    ninja ${targetPrefix}ld "-j$NIX_BUILD_CORES"
+
+    # use `$NIX_CFLAGS_COMPILE` to make sure Meson picks up the new linker.
+    export NIX_CFLAGS_COMPILE+=" --ld-path=$PWD/${targetPrefix}ld"
+
+    popd > /dev/null
+  '';
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  dontMesonCheck = true;
+
+  postInstall = ''
+    ln -s '${targetPrefix}unwinddump' "$out/bin/${targetPrefix}dwarfdump"
+    ln -s unwinddump.1 "$out/share/man/man1/dwarfdump.1"
+    ln -s ld-classic.1 "$out/share/man/man1/ld.1"
+    ln -s ld.1 "$out/share/man/man1/ld64.1"
+    moveToOutput lib/libprunetrie.a "$dev"
+  '';
+
+  __structuredAttrs = true;
+
+  passthru.updateScript = gitUpdater { rev-prefix = "ld64-"; };
+
+  meta = {
+    description = "The classic linker for Darwin";
+    homepage = "https://opensource.apple.com/releases/";
+    license = lib.licenses.apple-psl20;
+    mainProgram = "ld";
+    maintainers = with lib.maintainers; [ reckenrode ];
+    platforms = lib.platforms.unix;
+  };
+})
