From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pkgsMusl.firefox: fix build
Date: Fri, 23 Sep 2022 17:54:26 +0000
Message-ID: <191060.c1256510427@nixpkgs.nixlore.dev>
In-Reply-To: <191060@nixpkgs.nixlore.dev>
References: <191060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191060#issuecomment-1256510427
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the dynamic linker issues, maybe?
```diff
diff --git a/xpcom/glue/standalone/nsXPCOMGlue.cpp b/xpcom/glue/standalone/nsXPCOMGlue.cpp
index 205f2ae..f594c39 100644
--- a/xpcom/glue/standalone/nsXPCOMGlue.cpp
+++ b/xpcom/glue/standalone/nsXPCOMGlue.cpp
@@ -104,7 +104,7 @@ static NSFuncPtr GetSymbol(LibHandleType aLibHandle, const char* aSymbol) {
   return (NSFuncPtr)dlsym(aLibHandle, aSymbol);
 }
 
-#  if !defined(MOZ_LINKER) && !defined(__ANDROID__)
+#  if !defined(MOZ_LINKER) && !defined(__ANDROID__) && 0
 static void CloseLibHandle(LibHandleType aLibHandle) { dlclose(aLibHandle); }
 #  endif
 #endif
@@ -132,7 +132,7 @@ using ReadDependentCBResult = ::mozilla::Result<::mozilla::Ok, DLErrorType>;
 
 static ReadDependentCBResult ReadDependentCB(
     pathstr_t aDependentLib, LibLoadingStrategy aLibLoadingStrategy) {
-#if !defined(MOZ_LINKER) && !defined(__ANDROID__)
+#if !defined(MOZ_LINKER) && !defined(__ANDROID__) && 0
   // Don't bother doing a ReadAhead if we're not in the parent process.
   // What we need from the library should already be in the system file
   // cache.
@@ -179,7 +179,7 @@ struct ScopedCloseFileTraits {
 };
 typedef Scoped<ScopedCloseFileTraits> ScopedCloseFile;
 
-#if !defined(MOZ_LINKER) && !defined(__ANDROID__)
+#if !defined(MOZ_LINKER) && !defined(__ANDROID__) && 0
 static void XPCOMGlueUnload() {
   while (sTop) {
     CloseLibHandle(sTop->libHandle);
@@ -216,7 +216,7 @@ using XPCOMGlueLoadResult =
 
 static XPCOMGlueLoadResult XPCOMGlueLoad(
     const char* aXPCOMFile, LibLoadingStrategy aLibLoadingStrategy) {
-#if defined(MOZ_LINKER) || defined(__ANDROID__)
+#if defined(MOZ_LINKER) || defined(__ANDROID__) || 1
   ReadDependentCBResult readDependentCBResult =
       ReadDependentCB(aXPCOMFile, aLibLoadingStrategy);
   if (readDependentCBResult.isErr()) {
