From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbluray: fix various java related issues
Date: Mon, 15 Aug 2022 15:14:48 +0000
Message-ID: <186474.c1215139875@nixpkgs.nixlore.dev>
In-Reply-To: <186474@nixpkgs.nixlore.dev>
References: <186474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186474#issuecomment-1215139875
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails to compile

```
src/util/bits.c: In function 'bs_read':
src/util/bits.c:221:9: warning: ignoring return value of 'file_seek' declared with attribute 'warn_unused_result' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-result-Wunused-result8;;]
  221 |         file_seek(bs->fp, bs->pos, SEEK_SET);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/util/bits.c: In function 'bs_skip':
src/util/bits.c:248:9: warning: ignoring return value of 'file_seek' declared with attribute 'warn_unused_result' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-result-Wunused-result8;;]
  248 |         file_seek(bs->fp, bs->pos, SEEK_SET);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  CC       src/util/libbluray_la-event_queue.lo
  CC       src/util/libbluray_la-logging.lo
  CC       src/util/libbluray_la-mutex.lo
  CC       src/util/libbluray_la-refcnt.lo
  CC       src/util/libbluray_la-strutl.lo
  CC       src/util/libbluray_la-time.lo
  CC       src/libbluray/bdj/libbluray_la-bdj.lo
src/libbluray/bdj/bdj.c: In function '_find_libbluray_jar0':
src/libbluray/bdj/bdj.c:536:9: error: 'JARDIR' undeclared (first use in this function)
  536 |         JARDIR "/" BDJ_JARFILE,
      |         ^~~~~~
src/libbluray/bdj/bdj.c:536:9: note: each undeclared identifier is reported only once for each function it appears in
src/libbluray/bdj/bdj.c:536:16: error: expected '}' before string constant
  536 |         JARDIR "/" BDJ_JARFILE,
      |                ^~~
src/libbluray/bdj/bdj.c:531:45: note: to match this '{'
  531 |     static const char * const jar_paths[] = {
      |                                             ^
make[1]: *** [Makefile:1940: src/libbluray/bdj/libbluray_la-bdj.lo] Error 1
make[1]: Leaving directory '/build/libbluray-1.3.1'
```
