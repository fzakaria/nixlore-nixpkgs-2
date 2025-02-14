From: "samos667" <samos667@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qt5.qtbase
Date: Fri, 14 Feb 2025 11:45:30 +0000
Message-ID: <228371.c2659124316@nixpkgs.nixlore.dev>
In-Reply-To: <228371@nixpkgs.nixlore.dev>
References: <228371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228371#issuecomment-2659124316
X-GitHub-Login: samos667
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes but when setting nixpkgs.hostPlatform.gcc.tune it will normally append NIX_CFLAGS_COMPILE for C packages building.

For my case when setting for rocketlake arch it's impossible to build qtbase5 because (I think) conditional preprocessor are triggered twice:
```
global/qfloat16_f16c.c:52:6: error: redefinition of 'void qFloatToFloat16_fast(quint16*, const float*, qsizetype)'
   52 | void qFloatToFloat16_fast(quint16 *out, const float *in, qsizetype len) Q_DECL_NOEXCEPT
      |      ^~~~~~~~~~~~~~~~~~~~
global/qfloat16.cpp:253:13: note: 'void qFloatToFloat16_fast(quint16*, const float*, qsizetype)' previously defined here
  253 | static void qFloatToFloat16_fast(quint16 *, const float *, qsizetype) noexcept
      |             ^~~~~~~~~~~~~~~~~~~~
global/qfloat16_f16c.c:68:6: error: redefinition of 'void qFloatFromFloat16_fast(float*, const quint16*, qsizetype)'
   68 | void qFloatFromFloat16_fast(float *out, const quint16 *in, qsizetype len) Q_DECL_NOEXCEPT
      |      ^~~~~~~~~~~~~~~~~~~~~~
global/qfloat16.cpp:258:13: note: 'void qFloatFromFloat16_fast(float*, const quint16*, qsizetype)' previously defined here
  258 | static void qFloatFromFloat16_fast(float *, const quint16 *, qsizetype) noexcept
      |             ^~~~~~~~~~~~~~~~~~~~~~
```
