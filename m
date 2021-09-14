From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.beautifulsoup4 fails to build on Darwin
Date: Tue, 14 Sep 2021 05:55:00 +0000
Message-ID: <137678.c918828751@nixpkgs.nixlore.dev>
In-Reply-To: <137678@nixpkgs.nixlore.dev>
References: <137678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137678#issuecomment-918828751
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the errors from the log:
```
E           bs4.builder.ParserRejectedMarkup: The markup you provided was rejected by the parser. Trying a different parser or a different encoding may help.
E
E           Original exception(s) from parser:
E            LookupError: unknown encoding: 'b'iso8859-8''
E            UnicodeDecodeError: 'utf-8' codec can't decode byte 0xed in position 0: invalid continuation byte
E            LookupError: unknown encoding: 'b'windows-1252''```
```

Some of which, at least, appear to come from [`python3Packages.lxml`](https://github.com/lxml/lxml/blob/5c8edfa39b0e31490a581740aaff44656ec72348/src/lxml/parser.pxi#L835-L837).

```
$ nix-shell -p 'python3.withPackages (ps: [ps.lxml])' \
  --run "python3 -c 'import lxml.etree; lxml.etree.HTMLParser(encoding=\"windows-1252\")'"
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "src/lxml/parser.pxi", line 1709, in lxml.etree.HTMLParser.__init__
  File "src/lxml/parser.pxi", line 837, in lxml.etree._BaseParser.__init__
LookupError: unknown encoding: 'b'windows-1252''
```
