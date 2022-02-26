From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Sat, 26 Feb 2022 13:31:47 +0000
Message-ID: <161003.c1052125604@nixpkgs.nixlore.dev>
In-Reply-To: <161003@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#issuecomment-1052125604
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a look at converting MIME types to Apple's UTI, it's fairly easy but many MIME types are missing.

The code (with idiosyncratic indentation) for MIMEtoUTI.c:
```c
#include <stdio.h>

#include <CoreServices/CoreServices.h>

int main(int argc, char *argv[]) {
  CFArrayRef uti = UTTypeCreateAllIdentifiersForTag
    ( kUTTagClassMIMEType
    , CFStringCreateWithCString( NULL
                               , argv[1]
                               , CFStringGetSystemEncoding()
                               )
    , NULL
    );
  int i;
  for (i = 0; i < CFArrayGetCount(uti); i++) {
    printf( "%s\n"
          , CFStringGetCStringPtr( CFArrayGetValueAtIndex(uti,i)
                                 , CFStringGetSystemEncoding()
                                 )
          );
  }
  return 0;
}
```
Compiled like this `cc -framework CoreServices MIMEtoUTI.c -o MIMEtoUTI` and then called for a couple MIME types:
```console
toonn@terra ~/UTItest> ./MIMEtoUTI text/plain
public.plain-text
com.mathworks.matlab-source
toonn@terra ~/UTItest> ./MIMEtoUTI message/rfc822
com.apple.mail.email
toonn@terra ~/UTItest> ./MIMEtoUTI audio/opus
dyn.agq80c7perf1w855usz3u
```
The "dyn.whatever" is a pretty useless UTI, maybe we can use something like `org.nixos.audio.opus` as a fallback? Then at least we'd know what type it comes from.
