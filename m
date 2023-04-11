From: "hannesg" <hannesg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails on Raspberry Pi 3 B
Date: Tue, 11 Apr 2023 20:22:50 +0000
Message-ID: <167181.c1504043226@nixpkgs.nixlore.dev>
In-Reply-To: <167181@nixpkgs.nixlore.dev>
References: <167181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167181#issuecomment-1504043226
X-GitHub-Login: hannesg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have >500 MB ram available when running this.

I tried running program in gdb and got this stacktrace:

```
#0  0x0000fffff7e31344 in xmlXPathFreeNodeSet () from /nix/store/y0rs1z34a18ali139rrkkc3sh2ws2gji-libxml2-2.10.3/lib/libxml2.so.2
#1  0x0000fffff7e332cc in xmlXPathReleaseObject () from /nix/store/y0rs1z34a18ali139rrkkc3sh2ws2gji-libxml2-2.10.3/lib/libxml2.so.2
#2  0x0000fffff7e35c90 in xmlXPathFreeParserContext () from /nix/store/y0rs1z34a18ali139rrkkc3sh2ws2gji-libxml2-2.10.3/lib/libxml2.so.2
#3  0x0000fffff7e3e044 in xmlXPathCompiledEvalInternal () from /nix/store/y0rs1z34a18ali139rrkkc3sh2ws2gji-libxml2-2.10.3/lib/libxml2.so.2
#4  0x0000fffff7e3e2ec in xmlXPathCompiledEval () from /nix/store/y0rs1z34a18ali139rrkkc3sh2ws2gji-libxml2-2.10.3/lib/libxml2.so.2
#5  0x0000fffff7f79294 in xsltProcessUserParamInternal () from /nix/store/is1a391014pg81nimq1fqbzc48bmhr5s-libxslt-1.1.37/lib/libxslt.so.1
#6  0x0000fffff7f79adc in xsltEvalUserParams () from /nix/store/is1a391014pg81nimq1fqbzc48bmhr5s-libxslt-1.1.37/lib/libxslt.so.1
#7  0x0000fffff7f8c38c in xsltApplyStylesheetInternal () from /nix/store/is1a391014pg81nimq1fqbzc48bmhr5s-libxslt-1.1.37/lib/libxslt.so.1
#8  0x0000000000403ad4 in xsltProcess ()
#9  0x0000000000402970 in main ()
```

Next thing I tried was getting debug symbols for libxml. I rebuild libxml using this overlay:

```
self: super: {
  libxml2 = super.enableDebugging super.libxml2;
}
```

And the error went away completely. Do you have any hint how to debug this further? Maybe there is something wrong with `y0rs1z34a18ali139rrkkc3sh2ws2gji-libxml2-2.10.3`?
