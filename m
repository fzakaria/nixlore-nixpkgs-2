From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php74: 7.4.25 -> 7.4.26, php80: 8.0.12 -> 8.0.13
Date: Fri, 19 Nov 2021 20:40:28 +0000
Message-ID: <146488.c974448016@nixpkgs.nixlore.dev>
In-Reply-To: <146488@nixpkgs.nixlore.dev>
References: <146488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146488#issuecomment-974448016
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the mentioned log file, there appears to be `.so.so` extension:

```
================================================================================
/build/php-8.0.13/ext/xmlreader/tests/bug81521.phpt
================================================================================
Warning: PHP Startup: Unable to load dynamic library 'xmlreader.so' (tried: /build/php-8.0.13/ext/xmlreader/modules/xmlreader.so (/build/php-8.0.13/ext/xmlreader/modules/xmlreader.so: undefined symbol: dom_node_
class_entry), /build/php-8.0.13/ext/xmlreader/modules/xmlreader.so.so (/build/php-8.0.13/ext/xmlreader/modules/xmlreader.so.so: cannot open shared object file: No such file or directory)) in Unknown on line 0

Fatal error: Uncaught Error: Class "XMLReader" not found in /build/php-8.0.13/ext/xmlreader/tests/bug81521.php:2
Stack trace:
#0 {main}
  thrown in /build/php-8.0.13/ext/xmlreader/tests/bug81521.php on line 2
================================================================================
001+ Warning: PHP Startup: Unable to load dynamic library 'xmlreader.so' (tried: /build/php-8.0.13/ext/xmlreader/modules/xmlreader.so (/build/php-8.0.13/ext/xmlreader/modules/xmlreader.so: undefined symbol: dom_
node_class_entry), /build/php-8.0.13/ext/xmlreader/modules/xmlreader.so.so (/build/php-8.0.13/ext/xmlreader/modules/xmlreader.so.so: cannot open shared object file: No such file or directory)) in Unknown on line
 0
002+ 
001- Cannot access parser properties before loading data
002- Cannot access parser properties before loading data
003+ Fatal error: Uncaught Error: Class "XMLReader" not found in /build/php-8.0.13/ext/xmlreader/tests/bug81521.php:2
004+ Stack trace:
005+ #0 {main}
006+   thrown in /build/php-8.0.13/ext/xmlreader/tests/bug81521.php on line 2
================================================================================
```
