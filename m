From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] minify: 2.10.0 -> 2.11.1
Date: Sun, 17 Apr 2022 15:17:11 +0000
Message-ID: <169062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169062
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

minify: 2.10.0 -> 2.11.1
* Enable tests
```
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
=== RUN   TestMediatype
=== RUN   TestMediatype/text/html
=== RUN   TestMediatype/text/html;_charset=UTF-8
=== RUN   TestMediatype/text/html;_charset=UTF-8_;_param_=_"_;_"
=== RUN   TestMediatype/text/html,_text/css
--- PASS: TestMediatype (0.00s)
    --- PASS: TestMediatype/text/html (0.00s)
    --- PASS: TestMediatype/text/html;_charset=UTF-8 (0.00s)
    --- PASS: TestMediatype/text/html;_charset=UTF-8_;_param_=_"_;_" (0.00s)
    --- PASS: TestMediatype/text/html,_text/css (0.00s)
=== RUN   TestDataURI
=== RUN   TestDataURI/datx:x
=== RUN   TestDataURI/data:,text
=== RUN   TestDataURI/data:text/plain;charset=us-ascii,text
=== RUN   TestDataURI/data:TEXT/PLAIN;CHARSET=US-ASCII,text
=== RUN   TestDataURI/data:text/plain;charset=us-asciiz,text
=== RUN   TestDataURI/data:;base64,dGV4dA==
=== RUN   TestDataURI/data:text/svg+xml;base64,IyMjIyMj
=== RUN   TestDataURI/data:text/xml;version=2.0,content
=== RUN   TestDataURI/data:text/xml;_version_=_2.0,content
=== RUN   TestDataURI/data:,%23%23%23%23%23
=== RUN   TestDataURI/data:,%23%23%23%23%23%23
=== RUN   TestDataURI/data:text/x,<?xx?>
=== RUN   TestDataURI/data:text/other,"<⌘
=== RUN   TestDataURI/data:text/other,"<⌘>
=== RUN   TestDataURI/data:text/svg+xml,%3Csvg_height="100"_width="100"><circle_cx="50"_cy="50"_r="40"_stroke="black"_stroke-width="3"_fill="red"_/></svg>
--- PASS: TestDataURI (0.00s)
    --- PASS: TestDataURI/datx:x (0.00s)
    --- PASS: TestDataURI/data:,text (0.00s)
    --- PASS: TestDataURI/data:text/plain;charset=us-ascii,text (0.00s)
    --- PASS: TestDataURI/data:TEXT/PLAIN;CHARSET=US-ASCII,text (0.00s)
    --- PASS: TestDataURI/data:text/plain;charset=us-asciiz,text (0.00s)
    --- PASS: TestDataURI/data:;base64,dGV4dA== (0.00s)
    --- PASS: TestDataURI/data:text/svg+xml;base64,IyMjIyMj (0.00s)
    --- PASS: TestDataURI/data:text/xml;version=2.0,content (0.00s)
    --- PASS: TestDataURI/data:text/xml;_version_=_2.0,content (0.00s)
    --- PASS: TestDataURI/data:,%23%23%23%23%23 (0.00s)
    --- PASS: TestDataURI/data:,%23%23%23%23%23%23 (0.00s)
    --- PASS: TestDataURI/data:text/x,<?xx?> (0.00s)
    --- PASS: TestDataURI/data:text/other,"<⌘ (0.00s)
    --- PASS: TestDataURI/data:text/other,"<⌘> (0.00s)
    --- PASS: TestDataURI/data:text/svg+xml,%3Csvg_height="100"_width="100"><circle_cx="50"_cy="50"_r="40"_stroke="black"_stroke-width="3"_fill="red"_/></svg> (0.00s)
=== RUN   TestDecimal
=== RUN   TestDecimal/#00
=== RUN   TestDecimal/0
=== RUN   TestDecimal/.0
=== RUN   TestDecimal/1.0
=== RUN   TestDecimal/0.1
=== RUN   TestDecimal/+1
=== RUN   TestDecimal/-1
=== RUN   TestDecimal/-0.1
=== RUN   TestDecimal/10
=== RUN   TestDecimal/100
=== RUN   TestDecimal/1000
=== RUN   TestDecimal/0.001
=== RUN   TestDecimal/0.0001
=== RUN   TestDecimal/0.252
=== RUN   TestDecimal/1.252
=== RUN   TestDecimal/-1.252
=== RUN   TestDecimal/0.075
=== RUN   TestDecimal/789012345678901234567890123456789e9234567890123456789
=== RUN   TestDecimal/.000100009
=== RUN   TestDecimal/.0001000009
=== RUN   TestDecimal/.0001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009
=== RUN   TestDecimal/E\x1f
--- PASS: TestDecimal (0.00s)
    --- PASS: TestDecimal/#00 (0.00s)
    --- PASS: TestDecimal/0 (0.00s)
    --- PASS: TestDecimal/.0 (0.00s)
    --- PASS: TestDecimal/1.0 (0.00s)
    --- PASS: TestDecimal/0.1 (0.00s)
    --- PASS: TestDecimal/+1 (0.00s)
    --- PASS: TestDecimal/-1 (0.00s)
    --- PASS: TestDecimal/-0.1 (0.00s)
    --- PASS: TestDecimal/10 (0.00s)
    --- PASS: TestDecimal/100 (0.00s)
    --- PASS: TestDecimal/1000 (0.00s)
    --- PASS: TestDecimal/0.001 (0.00s)
    --- PASS: TestDecimal/0.0001 (0.00s)
    --- PASS: TestDecimal/0.252 (0.00s)
    --- PASS: TestDecimal/1.252 (0.00s)
    --- PASS: TestDecimal/-1.252 (0.00s)
    --- PASS: TestDecimal/0.075 (0.00s)
    --- PASS: TestDecimal/789012345678901234567890123456789e9234567890123456789 (0.00s)
    --- PASS: TestDecimal/.000100009 (0.00s)
    --- PASS: TestDecimal/.0001000009 (0.00s)
    --- PASS: TestDecimal/.0001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009 (0.00s)
    --- PASS: TestDecimal/E\x1f (0.00s)
=== RUN   TestDecimalTruncate
=== RUN   TestDecimalTruncate/0.1
=== RUN   TestDecimalTruncate/0.0001
=== RUN   TestDecimalTruncate/0.111
=== RUN   TestDecimalTruncate/0.111#01
=== RUN   TestDecimalTruncate/1.111
=== RUN   TestDecimalTruncate/0.075
=== RUN   TestDecimalTruncate/0.025
=== RUN   TestDecimalTruncate/0.105
=== RUN   TestDecimalTruncate/0.104
=== RUN   TestDecimalTruncate/9.99
=== RUN   TestDecimalTruncate/9.99#01
=== RUN   TestDecimalTruncate/8.88
=== RUN   TestDecimalTruncate/8.88#01
=== RUN   TestDecimalTruncate/8.00
=== RUN   TestDecimalTruncate/.88
=== RUN   TestDecimalTruncate/1.234
=== RUN   TestDecimalTruncate/33.33
=== RUN   TestDecimalTruncate/29.666
=== RUN   TestDecimalTruncate/1.51
=== RUN   TestDecimalTruncate/1.01
=== RUN   TestDecimalTruncate/.99
=== RUN   TestDecimalTruncate/-16.400000000000006
=== RUN   TestDecimalTruncate/1.00000000000001
=== RUN   TestDecimalTruncate/1.000000000000001
=== RUN   TestDecimalTruncate/1.000000000000009
=== RUN   TestDecimalTruncate/100000000000009
=== RUN   TestDecimalTruncate/1000000000000009
=== RUN   TestDecimalTruncate/10000000000000009
=== RUN   TestDecimalTruncate/139.99999999
--- PASS: TestDecimalTruncate (0.00s)
    --- PASS: TestDecimalTruncate/0.1 (0.00s)
    --- PASS: TestDecimalTruncate/0.0001 (0.00s)
    --- PASS: TestDecimalTruncate/0.111 (0.00s)
    --- PASS: TestDecimalTruncate/0.111#01 (0.00s)
    --- PASS: TestDecimalTruncate/1.111 (0.00s)
    --- PASS: TestDecimalTruncate/0.075 (0.00s)
    --- PASS: TestDecimalTruncate/0.025 (0.00s)
    --- PASS: TestDecimalTruncate/0.105 (0.00s)
    --- PASS: TestDecimalTruncate/0.104 (0.00s)
    --- PASS: TestDecimalTruncate/9.99 (0.00s)
    --- PASS: TestDecimalTruncate/9.99#01 (0.00s)
    --- PASS: TestDecimalTruncate/8.88 (0.00s)
    --- PASS: TestDecimalTruncate/8.88#01 (0.00s)
    --- PASS: TestDecimalTruncate/8.00 (0.00s)
    --- PASS: TestDecimalTruncate/.88 (0.00s)
    --- PASS: TestDecimalTruncate/1.234 (0.00s)
    --- PASS: TestDecimalTruncate/33.33 (0.00s)
    --- PASS: TestDecimalTruncate/29.666 (0.00s)
    --- PASS: TestDecimalTruncate/1.51 (0.00s)
    --- PASS: TestDecimalTruncate/1.01 (0.00s)
    --- PASS: TestDecimalTruncate/.99 (0.00s)
    --- PASS: TestDecimalTruncate/-16.400000000000006 (0.00s)
    --- PASS: TestDecimalTruncate/1.00000000000001 (0.00s)
    --- PASS: TestDecimalTruncate/1.000000000000001 (0.00s)
    --- PASS: TestDecimalTruncate/1.000000000000009 (0.00s)
    --- PASS: TestDecimalTruncate/100000000000009 (0.00s)
    --- PASS: TestDecimalTruncate/1000000000000009 (0.00s)
    --- PASS: TestDecimalTruncate/10000000000000009 (0.00s)
    --- PASS: TestDecimalTruncate/139.99999999 (0.00s)
=== RUN   TestNumber
=== RUN   TestNumber/#00
=== RUN   TestNumber/0
=== RUN   TestNumber/.0
=== RUN   TestNumber/1.0
=== RUN   TestNumber/0.1
=== RUN   TestNumber/+1
=== RUN   TestNumber/-1
=== RUN   TestNumber/-0.1
=== RUN   TestNumber/10
=== RUN   TestNumber/100
=== RUN   TestNumber/1000
=== RUN   TestNumber/0.001
=== RUN   TestNumber/0.0001
=== RUN   TestNumber/100e1
=== RUN   TestNumber/1e10
=== RUN   TestNumber/1e-10
=== RUN   TestNumber/1000e-7
=== RUN   TestNumber/1000e-6
=== RUN   TestNumber/1.1e+1
=== RUN   TestNumber/1.1e-1
=== RUN   TestNumber/1.1e6
=== RUN   TestNumber/1.1e
=== RUN   TestNumber/1.1e+
=== RUN   TestNumber/0.252
=== RUN   TestNumber/1.252
=== RUN   TestNumber/-1.252
=== RUN   TestNumber/0.075
=== RUN   TestNumber/789012345678901234567890123456789e9234567890123456789
=== RUN   TestNumber/.000100009
=== RUN   TestNumber/.0001000009
=== RUN   TestNumber/.0001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009
=== RUN   TestNumber/.6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003e-9
=== RUN   TestNumber/E\x1f
=== RUN   TestNumber/1e9223372036854775807
=== RUN   TestNumber/11e9223372036854775807
=== RUN   TestNumber/.01e-9223372036854775808
=== RUN   TestNumber/.011e-9223372036854775808
=== RUN   TestNumber/.12345e8
=== RUN   TestNumber/.12345e7
=== RUN   TestNumber/.12345e6
=== RUN   TestNumber/.12345e5
=== RUN   TestNumber/.012345e6
=== RUN   TestNumber/.12345e4
=== RUN   TestNumber/-.12345e4
=== RUN   TestNumber/.12345e0
=== RUN   TestNumber/.12345e-1
=== RUN   TestNumber/.12345e-2
=== RUN   TestNumber/.12345e-3
=== RUN   TestNumber/.12345e-4
=== RUN   TestNumber/.12345e-5
=== RUN   TestNumber/.123456e-3
=== RUN   TestNumber/.123456e-2
=== RUN   TestNumber/.1234567e-4
=== RUN   TestNumber/.1234567e-3
=== RUN   TestNumber/12345678e-1
=== RUN   TestNumber/72.e-3
=== RUN   TestNumber/7640e-2
=== RUN   TestNumber/10.e-3
=== RUN   TestNumber/.0319e3
=== RUN   TestNumber/39.7e-2
=== RUN   TestNumber/39.7e-3
=== RUN   TestNumber/.01e1
=== RUN   TestNumber/.001e1
=== RUN   TestNumber/39.7e-5
--- PASS: TestNumber (0.00s)
    --- PASS: TestNumber/#00 (0.00s)
    --- PASS: TestNumber/0 (0.00s)
    --- PASS: TestNumber/.0 (0.00s)
    --- PASS: TestNumber/1.0 (0.00s)
    --- PASS: TestNumber/0.1 (0.00s)
    --- PASS: TestNumber/+1 (0.00s)
    --- PASS: TestNumber/-1 (0.00s)
    --- PASS: TestNumber/-0.1 (0.00s)
    --- PASS: TestNumber/10 (0.00s)
    --- PASS: TestNumber/100 (0.00s)
    --- PASS: TestNumber/1000 (0.00s)
    --- PASS: TestNumber/0.001 (0.00s)
    --- PASS: TestNumber/0.0001 (0.00s)
    --- PASS: TestNumber/100e1 (0.00s)
    --- PASS: TestNumber/1e10 (0.00s)
    --- PASS: TestNumber/1e-10 (0.00s)
    --- PASS: TestNumber/1000e-7 (0.00s)
    --- PASS: TestNumber/1000e-6 (0.00s)
    --- PASS: TestNumber/1.1e+1 (0.00s)
    --- PASS: TestNumber/1.1e-1 (0.00s)
    --- PASS: TestNumber/1.1e6 (0.00s)
    --- PASS: TestNumber/1.1e (0.00s)
    --- PASS: TestNumber/1.1e+ (0.00s)
    --- PASS: TestNumber/0.252 (0.00s)
    --- PASS: TestNumber/1.252 (0.00s)
    --- PASS: TestNumber/-1.252 (0.00s)
    --- PASS: TestNumber/0.075 (0.00s)
    --- PASS: TestNumber/789012345678901234567890123456789e9234567890123456789 (0.00s)
    --- PASS: TestNumber/.000100009 (0.00s)
    --- PASS: TestNumber/.0001000009 (0.00s)
    --- PASS: TestNumber/.0001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009 (0.00s)
    --- PASS: TestNumber/.6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003e-9 (0.00s)
    --- PASS: TestNumber/E\x1f (0.00s)
    --- PASS: TestNumber/1e9223372036854775807 (0.00s)
    --- PASS: TestNumber/11e9223372036854775807 (0.00s)
    --- PASS: TestNumber/.01e-9223372036854775808 (0.00s)
    --- PASS: TestNumber/.011e-9223372036854775808 (0.00s)
    --- PASS: TestNumber/.12345e8 (0.00s)
    --- PASS: TestNumber/.12345e7 (0.00s)
    --- PASS: TestNumber/.12345e6 (0.00s)
    --- PASS: TestNumber/.12345e5 (0.00s)
    --- PASS: TestNumber/.012345e6 (0.00s)
    --- PASS: TestNumber/.12345e4 (0.00s)
    --- PASS: TestNumber/-.12345e4 (0.00s)
    --- PASS: TestNumber/.12345e0 (0.00s)
    --- PASS: TestNumber/.12345e-1 (0.00s)
    --- PASS: TestNumber/.12345e-2 (0.00s)
    --- PASS: TestNumber/.12345e-3 (0.00s)
    --- PASS: TestNumber/.12345e-4 (0.00s)
    --- PASS: TestNumber/.12345e-5 (0.00s)
    --- PASS: TestNumber/.123456e-3 (0.00s)
    --- PASS: TestNumber/.123456e-2 (0.00s)
    --- PASS: TestNumber/.1234567e-4 (0.00s)
    --- PASS: TestNumber/.1234567e-3 (0.00s)
    --- PASS: TestNumber/12345678e-1 (0.00s)
    --- PASS: TestNumber/72.e-3 (0.00s)
    --- PASS: TestNumber/7640e-2 (0.00s)
    --- PASS: TestNumber/10.e-3 (0.00s)
    --- PASS: TestNumber/.0319e3 (0.00s)
    --- PASS: TestNumber/39.7e-2 (0.00s)
    --- PASS: TestNumber/39.7e-3 (0.00s)
    --- PASS: TestNumber/.01e1 (0.00s)
    --- PASS: TestNumber/.001e1 (0.00s)
    --- PASS: TestNumber/39.7e-5 (0.00s)
=== RUN   TestNumberTruncate
=== RUN   TestNumberTruncate/0.1
=== RUN   TestNumberTruncate/0.01
=== RUN   TestNumberTruncate/0.001
=== RUN   TestNumberTruncate/0.0001
=== RUN   TestNumberTruncate/1000
=== RUN   TestNumberTruncate/1234
=== RUN   TestNumberTruncate/0.111
=== RUN   TestNumberTruncate/0.111#01
=== RUN   TestNumberTruncate/0.075
=== RUN   TestNumberTruncate/0.025
=== RUN   TestNumberTruncate/0.105
=== RUN   TestNumberTruncate/0.104
=== RUN   TestNumberTruncate/9.99
=== RUN   TestNumberTruncate/9.99#01
=== RUN   TestNumberTruncate/99
=== RUN   TestNumberTruncate/999
=== RUN   TestNumberTruncate/99e1
=== RUN   TestNumberTruncate/99.9
=== RUN   TestNumberTruncate/999.9
=== RUN   TestNumberTruncate/999.99
=== RUN   TestNumberTruncate/111.99
=== RUN   TestNumberTruncate/8.88
=== RUN   TestNumberTruncate/8.88#01
=== RUN   TestNumberTruncate/8.00
=== RUN   TestNumberTruncate/.88
=== RUN   TestNumberTruncate/1.234
=== RUN   TestNumberTruncate/33.33
=== RUN   TestNumberTruncate/29.666
=== RUN   TestNumberTruncate/1.51
=== RUN   TestNumberTruncate/1.51#01
=== RUN   TestNumberTruncate/1.01
=== RUN   TestNumberTruncate/1.01#01
=== RUN   TestNumberTruncate/1.01#02
=== RUN   TestNumberTruncate/.99
=== RUN   TestNumberTruncate/-16.400000000000006
=== RUN   TestNumberTruncate/1.00000000000001
=== RUN   TestNumberTruncate/1.000000000000001
=== RUN   TestNumberTruncate/1.000000000000009
=== RUN   TestNumberTruncate/100000000000009
=== RUN   TestNumberTruncate/1000000000000009
=== RUN   TestNumberTruncate/10000000000000009
=== RUN   TestNumberTruncate/0.0000100000000000009
=== RUN   TestNumberTruncate/.000333336
=== RUN   TestNumberTruncate/.0003333337
=== RUN   TestNumberTruncate/.000033335
=== RUN   TestNumberTruncate/.0000333336
=== RUN   TestNumberTruncate/.00003333337
=== RUN   TestNumberTruncate/.0000000003333337
=== RUN   TestNumberTruncate/.00000000003333338
=== RUN   TestNumberTruncate/.333336e-3
=== RUN   TestNumberTruncate/.3333337e-3
=== RUN   TestNumberTruncate/.33335e-4
=== RUN   TestNumberTruncate/.333336e-4
=== RUN   TestNumberTruncate/.3333337e-4
=== RUN   TestNumberTruncate/.000033333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333395
=== RUN   TestNumberTruncate/.0000333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333396
=== RUN   TestNumberTruncate/.00003333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333397
=== RUN   TestNumberTruncate/.0000033333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333395
=== RUN   TestNumberTruncate/.33333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333395e-4
=== RUN   TestNumberTruncate/.333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333396e-4
=== RUN   TestNumberTruncate/.3333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333397e-4
=== RUN   TestNumberTruncate/.3333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333397e-902
=== RUN   TestNumberTruncate/.3333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333397e-903
=== RUN   TestNumberTruncate/29.629775e-9
=== RUN   TestNumberTruncate/e-9223372036854775808
=== RUN   TestNumberTruncate/139.99999999
--- PASS: TestNumberTruncate (0.00s)
    --- PASS: TestNumberTruncate/0.1 (0.00s)
    --- PASS: TestNumberTruncate/0.01 (0.00s)
    --- PASS: TestNumberTruncate/0.001 (0.00s)
    --- PASS: TestNumberTruncate/0.0001 (0.00s)
    --- PASS: TestNumberTruncate/1000 (0.00s)
    --- PASS: TestNumberTruncate/1234 (0.00s)
    --- PASS: TestNumberTruncate/0.111 (0.00s)
    --- PASS: TestNumberTruncate/0.111#01 (0.00s)
    --- PASS: TestNumberTruncate/0.075 (0.00s)
    --- PASS: TestNumberTruncate/0.025 (0.00s)
    --- PASS: TestNumberTruncate/0.105 (0.00s)
    --- PASS: TestNumberTruncate/0.104 (0.00s)
    --- PASS: TestNumberTruncate/9.99 (0.00s)
    --- PASS: TestNumberTruncate/9.99#01 (0.00s)
    --- PASS: TestNumberTruncate/99 (0.00s)
    --- PASS: TestNumberTruncate/999 (0.00s)
    --- PASS: TestNumberTruncate/99e1 (0.00s)
    --- PASS: TestNumberTruncate/99.9 (0.00s)
    --- PASS: TestNumberTruncate/999.9 (0.00s)
    --- PASS: TestNumberTruncate/999.99 (0.00s)
    --- PASS: TestNumberTruncate/111.99 (0.00s)
    --- PASS: TestNumberTruncate/8.88 (0.00s)
    --- PASS: TestNumberTruncate/8.88#01 (0.00s)
    --- PASS: TestNumberTruncate/8.00 (0.00s)
    --- PASS: TestNumberTruncate/.88 (0.00s)
    --- PASS: TestNumberTruncate/1.234 (0.00s)
    --- PASS: TestNumberTruncate/33.33 (0.00s)
    --- PASS: TestNumberTruncate/29.666 (0.00s)
    --- PASS: TestNumberTruncate/1.51 (0.00s)
    --- PASS: TestNumberTruncate/1.51#01 (0.00s)
    --- PASS: TestNumberTruncate/1.01 (0.00s)
    --- PASS: TestNumberTruncate/1.01#01 (0.00s)
    --- PASS: TestNumberTruncate/1.01#02 (0.00s)
    --- PASS: TestNumberTruncate/.99 (0.00s)
    --- PASS: TestNumberTruncate/-16.400000000000006 (0.00s)
    --- PASS: TestNumberTruncate/1.00000000000001 (0.00s)
    --- PASS: TestNumberTruncate/1.000000000000001 (0.00s)
    --- PASS: TestNumberTruncate/1.000000000000009 (0.00s)
    --- PASS: TestNumberTruncate/100000000000009 (0.00s)
    --- PASS: TestNumberTruncate/1000000000000009 (0.00s)
    --- PASS: TestNumberTruncate/10000000000000009 (0.00s)
    --- PASS: TestNumberTruncate/0.0000100000000000009 (0.00s)
    --- PASS: TestNumberTruncate/.000333336 (0.00s)
    --- PASS: TestNumberTruncate/.0003333337 (0.00s)
    --- PASS: TestNumberTruncate/.000033335 (0.00s)
    --- PASS: TestNumberTruncate/.0000333336 (0.00s)
    --- PASS: TestNumberTruncate/.00003333337 (0.00s)
    --- PASS: TestNumberTruncate/.0000000003333337 (0.00s)
    --- PASS: TestNumberTruncate/.00000000003333338 (0.00s)
    --- PASS: TestNumberTruncate/.333336e-3 (0.00s)
    --- PASS: TestNumberTruncate/.3333337e-3 (0.00s)
    --- PASS: TestNumberTruncate/.33335e-4 (0.00s)
    --- PASS: TestNumberTruncate/.333336e-4 (0.00s)
    --- PASS: TestNumberTruncate/.3333337e-4 (0.00s)
    --- PASS: TestNumberTruncate/.000033333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333395 (0.00s)
    --- PASS: TestNumberTruncate/.0000333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333396 (0.00s)
    --- PASS: TestNumberTruncate/.00003333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333397 (0.00s)
    --- PASS: TestNumberTruncate/.0000033333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333395 (0.00s)
    --- PASS: TestNumberTruncate/.33333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333395e-4 (0.00s)
    --- PASS: TestNumberTruncate/.333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333396e-4 (0.00s)
    --- PASS: TestNumberTruncate/.3333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333397e-4 (0.00s)
    --- PASS: TestNumberTruncate/.3333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333397e-902 (0.00s)
    --- PASS: TestNumberTruncate/.3333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333333397e-903 (0.00s)
    --- PASS: TestNumberTruncate/29.629775e-9 (0.00s)
    --- PASS: TestNumberTruncate/e-9223372036854775808 (0.00s)
    --- PASS: TestNumberTruncate/139.99999999 (0.00s)
=== RUN   TestDecimalRandom
--- PASS: TestDecimalRandom (0.00s)
=== RUN   TestNumberRandom
--- PASS: TestNumberRandom (0.01s)
=== RUN   TestMain
--- PASS: TestMain (0.00s)
=== RUN   TestMinify
--- PASS: TestMinify (0.00s)
=== RUN   TestAdd
--- PASS: TestAdd (0.01s)
=== RUN   TestMatch
--- PASS: TestMatch (0.00s)
=== RUN   TestWildcard
--- PASS: TestWildcard (0.00s)
=== RUN   TestReader
--- PASS: TestReader (0.00s)
=== RUN   TestWriter
--- PASS: TestWriter (0.00s)
=== RUN   TestResponseWriter
--- PASS: TestResponseWriter (0.00s)
=== RUN   TestMiddleware
--- PASS: TestMiddleware (0.00s)
=== RUN   TestHelperProcess
--- PASS: TestHelperProcess (0.00s)
=== RUN   ExampleM_Minify_custom
--- PASS: ExampleM_Minify_custom (0.00s)
PASS
ok  	github.com/tdewolff/minify/v2	0.021s
testing: warning: no tests to run
PASS
ok  	github.com/tdewolff/minify/v2/benchmarks	0.002s [no tests to run]
=== RUN   TestConcat
--- PASS: TestConcat (0.00s)
=== RUN   TestConcatErr
--- PASS: TestConcatErr (0.00s)
=== RUN   TestConcatSep
--- PASS: TestConcatSep (0.00s)
=== RUN   TestConcatSepShort1
--- PASS: TestConcatSepShort1 (0.00s)
=== RUN   TestConcatSepShort2
--- PASS: TestConcatSepShort2 (0.00s)
=== RUN   TestConcatSepShort3
--- PASS: TestConcatSepShort3 (0.00s)
=== RUN   TestConcatSepShort4
--- PASS: TestConcatSepShort4 (0.00s)
=== RUN   TestConcatSepEmpty
--- PASS: TestConcatSepEmpty (0.00s)
=== RUN   TestIsDirUnix
=== RUN   TestIsDirUnix/SimpleFile
=== PAUSE TestIsDirUnix/SimpleFile
=== RUN   TestIsDirUnix/FileInCurrentDirectory
=== PAUSE TestIsDirUnix/FileInCurrentDirectory
=== RUN   TestIsDirUnix/FileInParentDirectory
=== PAUSE TestIsDirUnix/FileInParentDirectory
=== RUN   TestIsDirUnix/FileInFullyQualifiedDirectory
=== PAUSE TestIsDirUnix/FileInFullyQualifiedDirectory
=== CONT  TestIsDirUnix/SimpleFile
=== CONT  TestIsDirUnix/FileInFullyQualifiedDirectory
=== CONT  TestIsDirUnix/FileInParentDirectory
=== CONT  TestIsDirUnix/FileInCurrentDirectory
--- PASS: TestIsDirUnix (0.00s)
    --- PASS: TestIsDirUnix/SimpleFile (0.00s)
    --- PASS: TestIsDirUnix/FileInFullyQualifiedDirectory (0.00s)
    --- PASS: TestIsDirUnix/FileInParentDirectory (0.00s)
    --- PASS: TestIsDirUnix/FileInCurrentDirectory (0.00s)
PASS
ok  	github.com/tdewolff/minify/v2/cmd/minify	0.002s
=== RUN   TestCSS
=== RUN   TestCSS//*comment*/
=== RUN   TestCSS//*!_bang__comment_*/
=== RUN   TestCSS/a;
=== RUN   TestCSS/i{}/*!_bang__comment_*/
=== RUN   TestCSS/i_{_key:_value;_key2:_value;_}
=== RUN   TestCSS/.cla_.ss_>_#id_{_x:y;_}
=== RUN   TestCSS/.cla[id_^=_L]_{_x:y;_}
=== RUN   TestCSS/area:focus_{_outline_:_0;}
=== RUN   TestCSS/@import_'file';
=== RUN   TestCSS/@import_url('file');
=== RUN   TestCSS/@import_url(//url);
=== RUN   TestCSS/@import_url(_//url_);
=== RUN   TestCSS/@import_url();
=== RUN   TestCSS/@font-face_{_x:y;_}
=== RUN   TestCSS/input[type="radio"]{x:y}
=== RUN   TestCSS/input[type="radio"_i]{x:y}
=== RUN   TestCSS/DIV{margin:1em}
=== RUN   TestCSS/.CLASS{margin:1em}
=== RUN   TestCSS/@MEDIA_all{}
=== RUN   TestCSS/@media_only_screen_and_(max-width_:_800px){}
=== RUN   TestCSS/@media_(-webkit-min-device-pixel-ratio:1.5),(min-resolution:1.5dppx){}
=== RUN   TestCSS/[class^=icon-]_i[class^=icon-],i[class*="_icon-"]{x:y}
=== RUN   TestCSS/html{line-height:1;}html{line-height:1;}
=== RUN   TestCSS/a_{_b:_1
=== RUN   TestCSS/@unknown_{_border:1px_solid_#000_}
=== RUN   TestCSS/:root_{_--custom-variable:0px;_}
=== RUN   TestCSS/@counter-style_Ident{}
=== RUN   TestCSS/a,_b_+_c_{_x:y;_}
=== RUN   TestCSS/.clearfix_{_*zoom:_1px;_}
=== RUN   TestCSS/.clearfix_{_*zoom:_1px_}
=== RUN   TestCSS/.clearfix_{_order:4;_*zoom:_1px;_color:red;_}
=== RUN   TestCSS/input[type="\x00"]_{__a:_b_}.a{}
=== RUN   TestCSS/a{a:)'''
=== RUN   TestCSS/{T:l(
=== RUN   TestCSS/{background:0_0_0
=== RUN   TestCSS/{d:url(______0
=== RUN   TestCSS/{d:urL(_____'0
=== RUN   TestCSS/{-ms-filter:"
=== RUN   TestCSS/@import_url(
=== RUN   TestCSS/@import_url(_
=== RUN   TestCSS/@import_url(__)
--- PASS: TestCSS (0.00s)
    --- PASS: TestCSS//*comment*/ (0.00s)
    --- PASS: TestCSS//*!_bang__comment_*/ (0.00s)
    --- PASS: TestCSS/a; (0.00s)
    --- PASS: TestCSS/i{}/*!_bang__comment_*/ (0.00s)
    --- PASS: TestCSS/i_{_key:_value;_key2:_value;_} (0.00s)
    --- PASS: TestCSS/.cla_.ss_>_#id_{_x:y;_} (0.00s)
    --- PASS: TestCSS/.cla[id_^=_L]_{_x:y;_} (0.00s)
    --- PASS: TestCSS/area:focus_{_outline_:_0;} (0.00s)
    --- PASS: TestCSS/@import_'file'; (0.00s)
    --- PASS: TestCSS/@import_url('file'); (0.00s)
    --- PASS: TestCSS/@import_url(//url); (0.00s)
    --- PASS: TestCSS/@import_url(_//url_); (0.00s)
    --- PASS: TestCSS/@import_url(); (0.00s)
    --- PASS: TestCSS/@font-face_{_x:y;_} (0.00s)
    --- PASS: TestCSS/input[type="radio"]{x:y} (0.00s)
    --- PASS: TestCSS/input[type="radio"_i]{x:y} (0.00s)
    --- PASS: TestCSS/DIV{margin:1em} (0.00s)
    --- PASS: TestCSS/.CLASS{margin:1em} (0.00s)
    --- PASS: TestCSS/@MEDIA_all{} (0.00s)
    --- PASS: TestCSS/@media_only_screen_and_(max-width_:_800px){} (0.00s)
    --- PASS: TestCSS/@media_(-webkit-min-device-pixel-ratio:1.5),(min-resolution:1.5dppx){} (0.00s)
    --- PASS: TestCSS/[class^=icon-]_i[class^=icon-],i[class*="_icon-"]{x:y} (0.00s)
    --- PASS: TestCSS/html{line-height:1;}html{line-height:1;} (0.00s)
    --- PASS: TestCSS/a_{_b:_1 (0.00s)
    --- PASS: TestCSS/@unknown_{_border:1px_solid_#000_} (0.00s)
    --- PASS: TestCSS/:root_{_--custom-variable:0px;_} (0.00s)
    --- PASS: TestCSS/@counter-style_Ident{} (0.00s)
    --- PASS: TestCSS/a,_b_+_c_{_x:y;_} (0.00s)
    --- PASS: TestCSS/.clearfix_{_*zoom:_1px;_} (0.00s)
    --- PASS: TestCSS/.clearfix_{_*zoom:_1px_} (0.00s)
    --- PASS: TestCSS/.clearfix_{_order:4;_*zoom:_1px;_color:red;_} (0.00s)
    --- PASS: TestCSS/input[type="\x00"]_{__a:_b_}.a{} (0.00s)
    --- PASS: TestCSS/a{a:)''' (0.00s)
    --- PASS: TestCSS/{T:l( (0.00s)
    --- PASS: TestCSS/{background:0_0_0 (0.00s)
    --- PASS: TestCSS/{d:url(______0 (0.00s)
    --- PASS: TestCSS/{d:urL(_____'0 (0.00s)
    --- PASS: TestCSS/{-ms-filter:" (0.00s)
    --- PASS: TestCSS/@import_url( (0.00s)
    --- PASS: TestCSS/@import_url(_ (0.00s)
    --- PASS: TestCSS/@import_url(__) (0.00s)
=== RUN   TestCSSInline
=== RUN   TestCSSInline//*comment*/
=== RUN   TestCSSInline//*!_bang__comment_*/
=== RUN   TestCSSInline/}
=== RUN   TestCSSInline/;
=== RUN   TestCSSInline/empty:
=== RUN   TestCSSInline/key:_value;
=== RUN   TestCSSInline/margin:_0_1;_padding:_0_1;
=== RUN   TestCSSInline/color:_#FF0000;
=== RUN   TestCSSInline/color:_#000000;
=== RUN   TestCSSInline/color:_#aabbccdd;
=== RUN   TestCSSInline/color:_#aabbccff;
=== RUN   TestCSSInline/color:_#aabbcc00;
=== RUN   TestCSSInline/color:_black;
=== RUN   TestCSSInline/color:_rgb(255,255,255);
=== RUN   TestCSSInline/color:_rgb(100%,100%,100%);
=== RUN   TestCSSInline/color:_rgba(255,0,0,1);
=== RUN   TestCSSInline/color:_rgba(255,0,0,2);
=== RUN   TestCSSInline/color:_rgba(255,0,0,0.5);
=== RUN   TestCSSInline/color:_rgba(0,0,0,-1);
=== RUN   TestCSSInline/color:_rgba(0%,0%,0%,0.2);
=== RUN   TestCSSInline/color:_rgba(0,0,0,0.5);
=== RUN   TestCSSInline/color:_rgba(0,0,0,0.264705882);
=== RUN   TestCSSInline/color:_rgba(0,0,0,0.025);
=== RUN   TestCSSInline/color:_rgba(255_0_0_/_1);
=== RUN   TestCSSInline/color:_rgba(0_100%_50%_/_100%);
=== RUN   TestCSSInline/color:_rgba(0_100%_50%_/_60%);
=== RUN   TestCSSInline/color:_rgb(20%,40%,60%,50%);
=== RUN   TestCSSInline/color:_rgb(0%,80%,100%,50%);
=== RUN   TestCSSInline/color:_rgb(1,2,3,90%);
=== RUN   TestCSSInline/color:_rgb(1,2,3,.01);
=== RUN   TestCSSInline/color:_rgb(1,2,3,.0099);
=== RUN   TestCSSInline/color:_hsla(5,0%,10%,0.75);
=== RUN   TestCSSInline/color:_hsl(0,100%,50%);
=== RUN   TestCSSInline/color:_hsl(-360,100%,50%);
=== RUN   TestCSSInline/color:_hsla(1,2%,3%,1);
=== RUN   TestCSSInline/color:_hsla(0,0%,0%,0);
=== RUN   TestCSSInline/color:_hsl(48,100%,50%);
=== RUN   TestCSSInline/color:_hsla(0_100%_50%_/_1);
=== RUN   TestCSSInline/color:_hsla(0_100%_50%_/_60%);
=== RUN   TestCSSInline/color:_hsla(400,_150%,_150%,_2);
=== RUN   TestCSSInline/background-color:transparent
=== RUN   TestCSSInline/background-position:top
=== RUN   TestCSSInline/background-position:bottom
=== RUN   TestCSSInline/background-position:center
=== RUN   TestCSSInline/background-position:left_50%
=== RUN   TestCSSInline/background-position:center_center
=== RUN   TestCSSInline/background-position:center_bottom
=== RUN   TestCSSInline/background-position:top_right
=== RUN   TestCSSInline/background-position:bottom_left
=== RUN   TestCSSInline/background-position:top_center
=== RUN   TestCSSInline/background-position:bottom_center
=== RUN   TestCSSInline/background-position:bottom_5%_right_0%
=== RUN   TestCSSInline/background-position:bottom_0_right_10%
=== RUN   TestCSSInline/background-position:top_10%_left_5%
=== RUN   TestCSSInline/background-position:top_10%_left
=== RUN   TestCSSInline/background-position:left_10%_top
=== RUN   TestCSSInline/background-position:center_left_5%
=== RUN   TestCSSInline/background-position:center_right_10%
=== RUN   TestCSSInline/background-position:right_.75rem_center
=== RUN   TestCSSInline/background-position:right_50%_bottom_50%
=== RUN   TestCSSInline/background-position:right_100%_bottom_100%
=== RUN   TestCSSInline/background-position:left_1%_center
=== RUN   TestCSSInline/background-position:center_top_1%
=== RUN   TestCSSInline/background-position:right_0_top_0
=== RUN   TestCSSInline/background-position:center_0px_center_0%
=== RUN   TestCSSInline/background-position:center_0px_center_0%,,right_0_top_0
=== RUN   TestCSSInline/background-repeat:space_space
=== RUN   TestCSSInline/background-repeat:round_round
=== RUN   TestCSSInline/background-repeat:repeat_repeat
=== RUN   TestCSSInline/background-repeat:no-repeat_no-repeat
=== RUN   TestCSSInline/background-repeat:repeat_no-repeat
=== RUN   TestCSSInline/background-repeat:no-repeat_repeat
=== RUN   TestCSSInline/background-repeat:no-repeat_repeat,,repeat_no-repeat
=== RUN   TestCSSInline/background-size:auto_auto
=== RUN   TestCSSInline/background-size:30%_auto
=== RUN   TestCSSInline/background-size:200px_auto
=== RUN   TestCSSInline/background-size:200px_auto,,30%_auto
=== RUN   TestCSSInline/background:red
=== RUN   TestCSSInline/background:red_none
=== RUN   TestCSSInline/background:red_none_0_0
=== RUN   TestCSSInline/background:#ff0000_none_1_1
=== RUN   TestCSSInline/background:#0000_1_1
=== RUN   TestCSSInline/background:transparent
=== RUN   TestCSSInline/background:transparent_no-repeat
=== RUN   TestCSSInline/background:#0000_none_padding-box_0_0_/_auto_auto_scroll_border-box_repeat_repeat
=== RUN   TestCSSInline/background:0_0_/_auto
=== RUN   TestCSSInline/background:0_0_/_auto_10%
=== RUN   TestCSSInline/background:0_/_auto_10%
=== RUN   TestCSSInline/background:0_0/200px_auto
=== RUN   TestCSSInline/background:0_0_no-repeat
=== RUN   TestCSSInline/background:0%_0%
=== RUN   TestCSSInline/background:left_top
=== RUN   TestCSSInline/background:no-repeat_repeat
=== RUN   TestCSSInline/background:top_right
=== RUN   TestCSSInline/background:bottom_left
=== RUN   TestCSSInline/background:#fff_url(foo.svg)_no-repeat_right_.75rem_center_/_auto_calc(100%_-_1.5rem)
=== RUN   TestCSSInline/background:#fff_/_5%_auto
=== RUN   TestCSSInline/background:#fff_/_auto_5%
=== RUN   TestCSSInline/background:#fff_/_auto_78px
=== RUN   TestCSSInline/background:calc(5%-2%)_center
=== RUN   TestCSSInline/background:0_0_/_80%_no-repeat_url('firefox-logo.svg'),_white_0_0_url('lizard.png');
=== RUN   TestCSSInline/background:rgba(255,0,0,1)_url(foo.svg)_no-repeat_right_.75rem_center_/_auto_calc(100%_-_1.5rem)
=== RUN   TestCSSInline/background:left_top,#fff_/_5%_auto
=== RUN   TestCSSInline/box-shadow:0_0_0_0
=== RUN   TestCSSInline/box-shadow:0_0_0_0,0_0_0_0
=== RUN   TestCSSInline/box-shadow:0_inset_0_0_blue_0
=== RUN   TestCSSInline/box-shadow:rgba(0,0,0,0)_0_8px
=== RUN   TestCSSInline/box-shadow:_inset_.5em_0,,_.39em_0
=== RUN   TestCSSInline/box-shadow:initial
=== RUN   TestCSSInline/font-weight:_normal;
=== RUN   TestCSSInline/font-weight:_bold;
=== RUN   TestCSSInline/font:_;
=== RUN   TestCSSInline/font:_2em;
=== RUN   TestCSSInline/font:_caption;
=== RUN   TestCSSInline/font:_bold_5px_"Times_new_Roman","Sans-Serif";
=== RUN   TestCSSInline/font:_bold_xx-small_times_new_roman;
=== RUN   TestCSSInline/font:_normal_normal_normal_normal_20px_normal
=== RUN   TestCSSInline/font:27px/13px_arial,sans-serif
=== RUN   TestCSSInline/font:normal_normal_bold_normal_medium/normal_arial,sans-serif
=== RUN   TestCSSInline/font:400_medium/normal_'Arial'
=== RUN   TestCSSInline/font:medium/normal_'Arial'
=== RUN   TestCSSInline/font-family:'Arial',_'Times_New_Roman';
=== RUN   TestCSSInline/font-family:'a__b';
=== RUN   TestCSSInline/font-family:'_a_b_';
=== RUN   TestCSSInline/outline:_none;
=== RUN   TestCSSInline/outline:_solid_black_0;
=== RUN   TestCSSInline/outline:_none_black_medium;
=== RUN   TestCSSInline/outline:_none_!important;
=== RUN   TestCSSInline/border-left:_none;
=== RUN   TestCSSInline/border-left:_none_0;
=== RUN   TestCSSInline/border-left:_none_medium_currentcolor;
=== RUN   TestCSSInline/border-left:_0_dashed_red;
=== RUN   TestCSSInline/border-color:_currentcolor_red_currentcolor;
=== RUN   TestCSSInline/border-color:_currentcolor_currentcolor_currentcolor;
=== RUN   TestCSSInline/border-color:_red_red_red;
=== RUN   TestCSSInline/border-left-color:_currentcolor;
=== RUN   TestCSSInline/border-left-color:_black;
=== RUN   TestCSSInline/border:_medium_none;
=== RUN   TestCSSInline/outline-color:_white;
=== RUN   TestCSSInline/column-rule:_medium_currentcolor_none;
=== RUN   TestCSSInline/column-rule:_medium_white_none;
=== RUN   TestCSSInline/text-shadow:_white_5px_5px;
=== RUN   TestCSSInline/text-decoration:_currentcolor_none_solid
=== RUN   TestCSSInline/text-decoration:_white_none_solid
=== RUN   TestCSSInline/text-emphasis:_none_currentcolor
=== RUN   TestCSSInline/text-emphasis:_none_white
=== RUN   TestCSSInline/margin:_1_1_1_1;
=== RUN   TestCSSInline/margin:_1_2_1_2;
=== RUN   TestCSSInline/margin:_1_2_3_2;
=== RUN   TestCSSInline/margin:_1_2_3_4;
=== RUN   TestCSSInline/margin:_1_1_1_a;
=== RUN   TestCSSInline/margin:_1_1_1_1_!important;
=== RUN   TestCSSInline/padding:.2em_.4em_.2em
=== RUN   TestCSSInline/margin:_0em;
=== RUN   TestCSSInline/filter:_progid_:_DXImageTransform.Microsoft.BasicImage(rotation=1);
=== RUN   TestCSSInline/filter:_progid:DXImageTransform.Microsoft.Alpha(Opacity=0);
=== RUN   TestCSSInline/content:_"a\_b";
=== RUN   TestCSSInline/content:_"a\__b\__c";
=== RUN   TestCSSInline/content:_"";
=== RUN   TestCSSInline/flex:5_1_0
=== RUN   TestCSSInline/flex:5_1_0%
=== RUN   TestCSSInline/flex:5_1_0px
=== RUN   TestCSSInline/flex:5_0_0%
=== RUN   TestCSSInline/flex:5_0_0px
=== RUN   TestCSSInline/flex:0_1_auto
=== RUN   TestCSSInline/flex:0_5_auto
=== RUN   TestCSSInline/flex:1_1_auto
=== RUN   TestCSSInline/flex:0_0_auto
=== RUN   TestCSSInline/flex:3_1_auto
=== RUN   TestCSSInline/flex:0_0_5000%
=== RUN   TestCSSInline/flex:initial
=== RUN   TestCSSInline/flex:auto
=== RUN   TestCSSInline/flex:none
=== RUN   TestCSSInline/flex:5_auto
=== RUN   TestCSSInline/flex:5_0px
=== RUN   TestCSSInline/flex:5_0%
=== RUN   TestCSSInline/flex:5_0
=== RUN   TestCSSInline/flex-basis:0px
=== RUN   TestCSSInline/flex-basis:0%
=== RUN   TestCSSInline/flex-basis:initial
=== RUN   TestCSSInline/flex-grow:initial
=== RUN   TestCSSInline/flex-shrink:initial
=== RUN   TestCSSInline/order:initial
=== RUN   TestCSSInline/text-decoration:_none_!important
=== RUN   TestCSSInline/color:#fff
=== RUN   TestCSSInline/border:2px_rgb(255,255,255);
=== RUN   TestCSSInline/margin:-1px
=== RUN   TestCSSInline/margin:+1px
=== RUN   TestCSSInline/margin:0.5em
=== RUN   TestCSSInline/margin:-0.5em
=== RUN   TestCSSInline/margin:05em
=== RUN   TestCSSInline/margin:.50em
=== RUN   TestCSSInline/margin:5.0em
=== RUN   TestCSSInline/margin:5000em
=== RUN   TestCSSInline/color:#c0c0c0
=== RUN   TestCSSInline/-ms-filter:_"progid:DXImageTransform.Microsoft.Alpha(Opacity=80)";
=== RUN   TestCSSInline/filter:_progid:DXImageTransform.Microsoft.Alpha(Opacity_=_80);
=== RUN   TestCSSInline/width:attr(Name_em)
=== RUN   TestCSSInline/content:CounterName
=== RUN   TestCSSInline/background:url('http://domain.com/image.png');
=== RUN   TestCSSInline/background:url(_'http://domain.com/image.png'_);
=== RUN   TestCSSInline/background:url(/*nocomment*/)
=== RUN   TestCSSInline/background:url(data:,text)
=== RUN   TestCSSInline/background:url('data:text/xml;_version_=_2.0,content')
=== RUN   TestCSSInline/background:url('data:\'",text')
=== RUN   TestCSSInline/margin:0_0_18px_0;
=== RUN   TestCSSInline/z-index:1000
=== RUN   TestCSSInline/z-index:calc(1000)
=== RUN   TestCSSInline/g:url('abc\_def')
=== RUN   TestCSSInline/url:local('abc\_def')
=== RUN   TestCSSInline/url:local('abc_def')_,_url('abc_def')_format('truetype')
=== RUN   TestCSSInline/unicode-range:U
=== RUN   TestCSSInline/unicode-range:U+
=== RUN   TestCSSInline/unicode-range:U+0-04FF
=== RUN   TestCSSInline/unicode-range:U+0-7F
=== RUN   TestCSSInline/unicode-range:U+000-FFF
=== RUN   TestCSSInline/unicode-range:U+1000-2FFF
=== RUN   TestCSSInline/unicode-range:U+2300-23FF,U+2A00-2aFf
=== RUN   TestCSSInline/unicode-range:U+25-FF
=== RUN   TestCSSInline/unicode-range:U+26
=== RUN   TestCSSInline/unicode-range:U+2600-26FF
=== RUN   TestCSSInline/unicode-range:u+1234-1234
=== RUN   TestCSSInline/unicode-range:U+26??,U+27??
=== RUN   TestCSSInline/unicode-range:U+26??,U+2680-2780
=== RUN   TestCSSInline/unicode-range:U+26??,U+2680-2690
=== RUN   TestCSSInline/unicode-range:U+0-10FFFF
=== RUN   TestCSSInline/MARGIN:1EM
=== RUN   TestCSSInline/color:CYAN
=== RUN   TestCSSInline/background:URL(x.PNG);
=== RUN   TestCSSInline/background:url(url)_TOP_RIGHT_REPEAT-Y
=== RUN   TestCSSInline/background:url(url)TOP_RIGHT_REPEAT-Y
=== RUN   TestCSSInline/margin:calc(10px)_calc(20px)
=== RUN   TestCSSInline/border-left:0_none
=== RUN   TestCSSInline/--custom-variable:0px;
=== RUN   TestCSSInline/--foo:_0px_;
=== RUN   TestCSSInline/--foo:_if(x_>_5)_this.width_=_10
=== RUN   TestCSSInline/--foo:_;
=== RUN   TestCSSInline/--foo:;
=== RUN   TestCSSInline/--foo:_initial_;
=== RUN   TestCSSInline/color=blue;
=== RUN   TestCSSInline/x:_white_,_white
=== RUN   TestCSSInline/width:calc(0%-0px)
=== RUN   TestCSSInline/width:calc(0%_-_0px)
=== RUN   TestCSSInline/width:calc(calc(0%_-_0px)_+_1em)
=== RUN   TestCSSInline/animation:Ident
=== RUN   TestCSSInline/animation-name:Ident
=== RUN   TestCSSInline/margin:_1_1;
=== RUN   TestCSSInline/margin:_1_2;
=== RUN   TestCSSInline/margin:_1_1_1;
=== RUN   TestCSSInline/margin:_1_2_1;
=== RUN   TestCSSInline/margin:_1_2_3;
=== RUN   TestCSSInline/color:_rgb(255,64,64);
=== RUN   TestCSSInline/color:_rgb(256,-34,2342435);
=== RUN   TestCSSInline/color:_rgb(120%,-45%,234234234%);
=== RUN   TestCSSInline/color:_rgb(0,_1,_ident);
=== RUN   TestCSSInline/color:_rgb(ident);
=== RUN   TestCSSInline/color:_hsl(0,-1%,-1%);
=== RUN   TestCSSInline/color:_hsl(-180,100%,50%);
=== RUN   TestCSSInline/margin:_rgb(ident);
=== RUN   TestCSSInline/filter:_progid:b().c.Alpha(rgba(x));
=== RUN   TestCSSInline/margin:_rgb((brackets));
=== RUN   TestCSSInline/background:_linear-gradient(-180deg,_#355FFF_0%,_#1F52FF_100%)_0%_0%_/_cover
=== RUN   TestCSSInline/font:1em_-apple-system
=== RUN   TestCSSInline/font:1em_-
=== RUN   TestCSSInline/color:rgba(255,255,255,0)
=== RUN   TestCSSInline/box-shadow:none
=== RUN   TestCSSInline/margin:var(--a,0px)
=== RUN   TestCSSInline/FONT-FAMILY:_ru"
=== RUN   TestCSSInline/d:hsl(0033333333333333333333333333333333333333333333333333333333333333333333333333333200,040000199823736,2444)
=== RUN   TestCSSInline/d:hsl(0033333333333333333333333333333333333333333333333333333333333333333333333333333200%,040000199823736,2444)
=== RUN   TestCSSInline/d:hsl(-360000000000000000000000000000,50%,50%)
=== RUN   TestCSSInline/d:hsl(360000000000000000000000000000,50%,50%)
=== RUN   TestCSSInline/background:none,,,,,,,,,,,,,,,#00ff00
=== RUN   TestCSSInline/background:rgba(100%)
--- PASS: TestCSSInline (0.00s)
    --- PASS: TestCSSInline//*comment*/ (0.00s)
    --- PASS: TestCSSInline//*!_bang__comment_*/ (0.00s)
    --- PASS: TestCSSInline/} (0.00s)
    --- PASS: TestCSSInline/; (0.00s)
    --- PASS: TestCSSInline/empty: (0.00s)
    --- PASS: TestCSSInline/key:_value; (0.00s)
    --- PASS: TestCSSInline/margin:_0_1;_padding:_0_1; (0.00s)
    --- PASS: TestCSSInline/color:_#FF0000; (0.00s)
    --- PASS: TestCSSInline/color:_#000000; (0.00s)
    --- PASS: TestCSSInline/color:_#aabbccdd; (0.00s)
    --- PASS: TestCSSInline/color:_#aabbccff; (0.00s)
    --- PASS: TestCSSInline/color:_#aabbcc00; (0.00s)
    --- PASS: TestCSSInline/color:_black; (0.00s)
    --- PASS: TestCSSInline/color:_rgb(255,255,255); (0.00s)
    --- PASS: TestCSSInline/color:_rgb(100%,100%,100%); (0.00s)
    --- PASS: TestCSSInline/color:_rgba(255,0,0,1); (0.00s)
    --- PASS: TestCSSInline/color:_rgba(255,0,0,2); (0.00s)
    --- PASS: TestCSSInline/color:_rgba(255,0,0,0.5); (0.00s)
    --- PASS: TestCSSInline/color:_rgba(0,0,0,-1); (0.00s)
    --- PASS: TestCSSInline/color:_rgba(0%,0%,0%,0.2); (0.00s)
    --- PASS: TestCSSInline/color:_rgba(0,0,0,0.5); (0.00s)
    --- PASS: TestCSSInline/color:_rgba(0,0,0,0.264705882); (0.00s)
    --- PASS: TestCSSInline/color:_rgba(0,0,0,0.025); (0.00s)
    --- PASS: TestCSSInline/color:_rgba(255_0_0_/_1); (0.00s)
    --- PASS: TestCSSInline/color:_rgba(0_100%_50%_/_100%); (0.00s)
    --- PASS: TestCSSInline/color:_rgba(0_100%_50%_/_60%); (0.00s)
    --- PASS: TestCSSInline/color:_rgb(20%,40%,60%,50%); (0.00s)
    --- PASS: TestCSSInline/color:_rgb(0%,80%,100%,50%); (0.00s)
    --- PASS: TestCSSInline/color:_rgb(1,2,3,90%); (0.00s)
    --- PASS: TestCSSInline/color:_rgb(1,2,3,.01); (0.00s)
    --- PASS: TestCSSInline/color:_rgb(1,2,3,.0099); (0.00s)
    --- PASS: TestCSSInline/color:_hsla(5,0%,10%,0.75); (0.00s)
    --- PASS: TestCSSInline/color:_hsl(0,100%,50%); (0.00s)
    --- PASS: TestCSSInline/color:_hsl(-360,100%,50%); (0.00s)
    --- PASS: TestCSSInline/color:_hsla(1,2%,3%,1); (0.00s)
    --- PASS: TestCSSInline/color:_hsla(0,0%,0%,0); (0.00s)
    --- PASS: TestCSSInline/color:_hsl(48,100%,50%); (0.00s)
    --- PASS: TestCSSInline/color:_hsla(0_100%_50%_/_1); (0.00s)
    --- PASS: TestCSSInline/color:_hsla(0_100%_50%_/_60%); (0.00s)
    --- PASS: TestCSSInline/color:_hsla(400,_150%,_150%,_2); (0.00s)
    --- PASS: TestCSSInline/background-color:transparent (0.00s)
    --- PASS: TestCSSInline/background-position:top (0.00s)
    --- PASS: TestCSSInline/background-position:bottom (0.00s)
    --- PASS: TestCSSInline/background-position:center (0.00s)
    --- PASS: TestCSSInline/background-position:left_50% (0.00s)
    --- PASS: TestCSSInline/background-position:center_center (0.00s)
    --- PASS: TestCSSInline/background-position:center_bottom (0.00s)
    --- PASS: TestCSSInline/background-position:top_right (0.00s)
    --- PASS: TestCSSInline/background-position:bottom_left (0.00s)
    --- PASS: TestCSSInline/background-position:top_center (0.00s)
    --- PASS: TestCSSInline/background-position:bottom_center (0.00s)
    --- PASS: TestCSSInline/background-position:bottom_5%_right_0% (0.00s)
    --- PASS: TestCSSInline/background-position:bottom_0_right_10% (0.00s)
    --- PASS: TestCSSInline/background-position:top_10%_left_5% (0.00s)
    --- PASS: TestCSSInline/background-position:top_10%_left (0.00s)
    --- PASS: TestCSSInline/background-position:left_10%_top (0.00s)
    --- PASS: TestCSSInline/background-position:center_left_5% (0.00s)
    --- PASS: TestCSSInline/background-position:center_right_10% (0.00s)
    --- PASS: TestCSSInline/background-position:right_.75rem_center (0.00s)
    --- PASS: TestCSSInline/background-position:right_50%_bottom_50% (0.00s)
    --- PASS: TestCSSInline/background-position:right_100%_bottom_100% (0.00s)
    --- PASS: TestCSSInline/background-position:left_1%_center (0.00s)
    --- PASS: TestCSSInline/background-position:center_top_1% (0.00s)
    --- PASS: TestCSSInline/background-position:right_0_top_0 (0.00s)
    --- PASS: TestCSSInline/background-position:center_0px_center_0% (0.00s)
    --- PASS: TestCSSInline/background-position:center_0px_center_0%,,right_0_top_0 (0.00s)
    --- PASS: TestCSSInline/background-repeat:space_space (0.00s)
    --- PASS: TestCSSInline/background-repeat:round_round (0.00s)
    --- PASS: TestCSSInline/background-repeat:repeat_repeat (0.00s)
    --- PASS: TestCSSInline/background-repeat:no-repeat_no-repeat (0.00s)
    --- PASS: TestCSSInline/background-repeat:repeat_no-repeat (0.00s)
    --- PASS: TestCSSInline/background-repeat:no-repeat_repeat (0.00s)
    --- PASS: TestCSSInline/background-repeat:no-repeat_repeat,,repeat_no-repeat (0.00s)
    --- PASS: TestCSSInline/background-size:auto_auto (0.00s)
    --- PASS: TestCSSInline/background-size:30%_auto (0.00s)
    --- PASS: TestCSSInline/background-size:200px_auto (0.00s)
    --- PASS: TestCSSInline/background-size:200px_auto,,30%_auto (0.00s)
    --- PASS: TestCSSInline/background:red (0.00s)
    --- PASS: TestCSSInline/background:red_none (0.00s)
    --- PASS: TestCSSInline/background:red_none_0_0 (0.00s)
    --- PASS: TestCSSInline/background:#ff0000_none_1_1 (0.00s)
    --- PASS: TestCSSInline/background:#0000_1_1 (0.00s)
    --- PASS: TestCSSInline/background:transparent (0.00s)
    --- PASS: TestCSSInline/background:transparent_no-repeat (0.00s)
    --- PASS: TestCSSInline/background:#0000_none_padding-box_0_0_/_auto_auto_scroll_border-box_repeat_repeat (0.00s)
    --- PASS: TestCSSInline/background:0_0_/_auto (0.00s)
    --- PASS: TestCSSInline/background:0_0_/_auto_10% (0.00s)
    --- PASS: TestCSSInline/background:0_/_auto_10% (0.00s)
    --- PASS: TestCSSInline/background:0_0/200px_auto (0.00s)
    --- PASS: TestCSSInline/background:0_0_no-repeat (0.00s)
    --- PASS: TestCSSInline/background:0%_0% (0.00s)
    --- PASS: TestCSSInline/background:left_top (0.00s)
    --- PASS: TestCSSInline/background:no-repeat_repeat (0.00s)
    --- PASS: TestCSSInline/background:top_right (0.00s)
    --- PASS: TestCSSInline/background:bottom_left (0.00s)
    --- PASS: TestCSSInline/background:#fff_url(foo.svg)_no-repeat_right_.75rem_center_/_auto_calc(100%_-_1.5rem) (0.00s)
    --- PASS: TestCSSInline/background:#fff_/_5%_auto (0.00s)
    --- PASS: TestCSSInline/background:#fff_/_auto_5% (0.00s)
    --- PASS: TestCSSInline/background:#fff_/_auto_78px (0.00s)
    --- PASS: TestCSSInline/background:calc(5%-2%)_center (0.00s)
    --- PASS: TestCSSInline/background:0_0_/_80%_no-repeat_url('firefox-logo.svg'),_white_0_0_url('lizard.png'); (0.00s)
    --- PASS: TestCSSInline/background:rgba(255,0,0,1)_url(foo.svg)_no-repeat_right_.75rem_center_/_auto_calc(100%_-_1.5rem) (0.00s)
    --- PASS: TestCSSInline/background:left_top,#fff_/_5%_auto (0.00s)
    --- PASS: TestCSSInline/box-shadow:0_0_0_0 (0.00s)
    --- PASS: TestCSSInline/box-shadow:0_0_0_0,0_0_0_0 (0.00s)
    --- PASS: TestCSSInline/box-shadow:0_inset_0_0_blue_0 (0.00s)
    --- PASS: TestCSSInline/box-shadow:rgba(0,0,0,0)_0_8px (0.00s)
    --- PASS: TestCSSInline/box-shadow:_inset_.5em_0,,_.39em_0 (0.00s)
    --- PASS: TestCSSInline/box-shadow:initial (0.00s)
    --- PASS: TestCSSInline/font-weight:_normal; (0.00s)
    --- PASS: TestCSSInline/font-weight:_bold; (0.00s)
    --- PASS: TestCSSInline/font:_; (0.00s)
    --- PASS: TestCSSInline/font:_2em; (0.00s)
    --- PASS: TestCSSInline/font:_caption; (0.00s)
    --- PASS: TestCSSInline/font:_bold_5px_"Times_new_Roman","Sans-Serif"; (0.00s)
    --- PASS: TestCSSInline/font:_bold_xx-small_times_new_roman; (0.00s)
    --- PASS: TestCSSInline/font:_normal_normal_normal_normal_20px_normal (0.00s)
    --- PASS: TestCSSInline/font:27px/13px_arial,sans-serif (0.00s)
    --- PASS: TestCSSInline/font:normal_normal_bold_normal_medium/normal_arial,sans-serif (0.00s)
    --- PASS: TestCSSInline/font:400_medium/normal_'Arial' (0.00s)
    --- PASS: TestCSSInline/font:medium/normal_'Arial' (0.00s)
    --- PASS: TestCSSInline/font-family:'Arial',_'Times_New_Roman'; (0.00s)
    --- PASS: TestCSSInline/font-family:'a__b'; (0.00s)
    --- PASS: TestCSSInline/font-family:'_a_b_'; (0.00s)
    --- PASS: TestCSSInline/outline:_none; (0.00s)
    --- PASS: TestCSSInline/outline:_solid_black_0; (0.00s)
    --- PASS: TestCSSInline/outline:_none_black_medium; (0.00s)
    --- PASS: TestCSSInline/outline:_none_!important; (0.00s)
    --- PASS: TestCSSInline/border-left:_none; (0.00s)
    --- PASS: TestCSSInline/border-left:_none_0; (0.00s)
    --- PASS: TestCSSInline/border-left:_none_medium_currentcolor; (0.00s)
    --- PASS: TestCSSInline/border-left:_0_dashed_red; (0.00s)
    --- PASS: TestCSSInline/border-color:_currentcolor_red_currentcolor; (0.00s)
    --- PASS: TestCSSInline/border-color:_currentcolor_currentcolor_currentcolor; (0.00s)
    --- PASS: TestCSSInline/border-color:_red_red_red; (0.00s)
    --- PASS: TestCSSInline/border-left-color:_currentcolor; (0.00s)
    --- PASS: TestCSSInline/border-left-color:_black; (0.00s)
    --- PASS: TestCSSInline/border:_medium_none; (0.00s)
    --- PASS: TestCSSInline/outline-color:_white; (0.00s)
    --- PASS: TestCSSInline/column-rule:_medium_currentcolor_none; (0.00s)
    --- PASS: TestCSSInline/column-rule:_medium_white_none; (0.00s)
    --- PASS: TestCSSInline/text-shadow:_white_5px_5px; (0.00s)
    --- PASS: TestCSSInline/text-decoration:_currentcolor_none_solid (0.00s)
    --- PASS: TestCSSInline/text-decoration:_white_none_solid (0.00s)
    --- PASS: TestCSSInline/text-emphasis:_none_currentcolor (0.00s)
    --- PASS: TestCSSInline/text-emphasis:_none_white (0.00s)
    --- PASS: TestCSSInline/margin:_1_1_1_1; (0.00s)
    --- PASS: TestCSSInline/margin:_1_2_1_2; (0.00s)
    --- PASS: TestCSSInline/margin:_1_2_3_2; (0.00s)
    --- PASS: TestCSSInline/margin:_1_2_3_4; (0.00s)
    --- PASS: TestCSSInline/margin:_1_1_1_a; (0.00s)
    --- PASS: TestCSSInline/margin:_1_1_1_1_!important; (0.00s)
    --- PASS: TestCSSInline/padding:.2em_.4em_.2em (0.00s)
    --- PASS: TestCSSInline/margin:_0em; (0.00s)
    --- PASS: TestCSSInline/filter:_progid_:_DXImageTransform.Microsoft.BasicImage(rotation=1); (0.00s)
    --- PASS: TestCSSInline/filter:_progid:DXImageTransform.Microsoft.Alpha(Opacity=0); (0.00s)
    --- PASS: TestCSSInline/content:_"a\_b"; (0.00s)
    --- PASS: TestCSSInline/content:_"a\__b\__c"; (0.00s)
    --- PASS: TestCSSInline/content:_""; (0.00s)
    --- PASS: TestCSSInline/flex:5_1_0 (0.00s)
    --- PASS: TestCSSInline/flex:5_1_0% (0.00s)
    --- PASS: TestCSSInline/flex:5_1_0px (0.00s)
    --- PASS: TestCSSInline/flex:5_0_0% (0.00s)
    --- PASS: TestCSSInline/flex:5_0_0px (0.00s)
    --- PASS: TestCSSInline/flex:0_1_auto (0.00s)
    --- PASS: TestCSSInline/flex:0_5_auto (0.00s)
    --- PASS: TestCSSInline/flex:1_1_auto (0.00s)
    --- PASS: TestCSSInline/flex:0_0_auto (0.00s)
    --- PASS: TestCSSInline/flex:3_1_auto (0.00s)
    --- PASS: TestCSSInline/flex:0_0_5000% (0.00s)
    --- PASS: TestCSSInline/flex:initial (0.00s)
    --- PASS: TestCSSInline/flex:auto (0.00s)
    --- PASS: TestCSSInline/flex:none (0.00s)
    --- PASS: TestCSSInline/flex:5_auto (0.00s)
    --- PASS: TestCSSInline/flex:5_0px (0.00s)
    --- PASS: TestCSSInline/flex:5_0% (0.00s)
    --- PASS: TestCSSInline/flex:5_0 (0.00s)
    --- PASS: TestCSSInline/flex-basis:0px (0.00s)
    --- PASS: TestCSSInline/flex-basis:0% (0.00s)
    --- PASS: TestCSSInline/flex-basis:initial (0.00s)
    --- PASS: TestCSSInline/flex-grow:initial (0.00s)
    --- PASS: TestCSSInline/flex-shrink:initial (0.00s)
    --- PASS: TestCSSInline/order:initial (0.00s)
    --- PASS: TestCSSInline/text-decoration:_none_!important (0.00s)
    --- PASS: TestCSSInline/color:#fff (0.00s)
    --- PASS: TestCSSInline/border:2px_rgb(255,255,255); (0.00s)
    --- PASS: TestCSSInline/margin:-1px (0.00s)
    --- PASS: TestCSSInline/margin:+1px (0.00s)
    --- PASS: TestCSSInline/margin:0.5em (0.00s)
    --- PASS: TestCSSInline/margin:-0.5em (0.00s)
    --- PASS: TestCSSInline/margin:05em (0.00s)
    --- PASS: TestCSSInline/margin:.50em (0.00s)
    --- PASS: TestCSSInline/margin:5.0em (0.00s)
    --- PASS: TestCSSInline/margin:5000em (0.00s)
    --- PASS: TestCSSInline/color:#c0c0c0 (0.00s)
    --- PASS: TestCSSInline/-ms-filter:_"progid:DXImageTransform.Microsoft.Alpha(Opacity=80)"; (0.00s)
    --- PASS: TestCSSInline/filter:_progid:DXImageTransform.Microsoft.Alpha(Opacity_=_80); (0.00s)
    --- PASS: TestCSSInline/width:attr(Name_em) (0.00s)
    --- PASS: TestCSSInline/content:CounterName (0.00s)
    --- PASS: TestCSSInline/background:url('http://domain.com/image.png'); (0.00s)
    --- PASS: TestCSSInline/background:url(_'http://domain.com/image.png'_); (0.00s)
    --- PASS: TestCSSInline/background:url(/*nocomment*/) (0.00s)
    --- PASS: TestCSSInline/background:url(data:,text) (0.00s)
    --- PASS: TestCSSInline/background:url('data:text/xml;_version_=_2.0,content') (0.00s)
    --- PASS: TestCSSInline/background:url('data:\'",text') (0.00s)
    --- PASS: TestCSSInline/margin:0_0_18px_0; (0.00s)
    --- PASS: TestCSSInline/z-index:1000 (0.00s)
    --- PASS: TestCSSInline/z-index:calc(1000) (0.00s)
    --- PASS: TestCSSInline/g:url('abc\_def') (0.00s)
    --- PASS: TestCSSInline/url:local('abc\_def') (0.00s)
    --- PASS: TestCSSInline/url:local('abc_def')_,_url('abc_def')_format('truetype') (0.00s)
    --- PASS: TestCSSInline/unicode-range:U (0.00s)
    --- PASS: TestCSSInline/unicode-range:U+ (0.00s)
    --- PASS: TestCSSInline/unicode-range:U+0-04FF (0.00s)
    --- PASS: TestCSSInline/unicode-range:U+0-7F (0.00s)
    --- PASS: TestCSSInline/unicode-range:U+000-FFF (0.00s)
    --- PASS: TestCSSInline/unicode-range:U+1000-2FFF (0.00s)
    --- PASS: TestCSSInline/unicode-range:U+2300-23FF,U+2A00-2aFf (0.00s)
    --- PASS: TestCSSInline/unicode-range:U+25-FF (0.00s)
    --- PASS: TestCSSInline/unicode-range:U+26 (0.00s)
    --- PASS: TestCSSInline/unicode-range:U+2600-26FF (0.00s)
    --- PASS: TestCSSInline/unicode-range:u+1234-1234 (0.00s)
    --- PASS: TestCSSInline/unicode-range:U+26??,U+27?? (0.00s)
    --- PASS: TestCSSInline/unicode-range:U+26??,U+2680-2780 (0.00s)
    --- PASS: TestCSSInline/unicode-range:U+26??,U+2680-2690 (0.00s)
    --- PASS: TestCSSInline/unicode-range:U+0-10FFFF (0.00s)
    --- PASS: TestCSSInline/MARGIN:1EM (0.00s)
    --- PASS: TestCSSInline/color:CYAN (0.00s)
    --- PASS: TestCSSInline/background:URL(x.PNG); (0.00s)
    --- PASS: TestCSSInline/background:url(url)_TOP_RIGHT_REPEAT-Y (0.00s)
    --- PASS: TestCSSInline/background:url(url)TOP_RIGHT_REPEAT-Y (0.00s)
    --- PASS: TestCSSInline/margin:calc(10px)_calc(20px) (0.00s)
    --- PASS: TestCSSInline/border-left:0_none (0.00s)
    --- PASS: TestCSSInline/--custom-variable:0px; (0.00s)
    --- PASS: TestCSSInline/--foo:_0px_; (0.00s)
    --- PASS: TestCSSInline/--foo:_if(x_>_5)_this.width_=_10 (0.00s)
    --- PASS: TestCSSInline/--foo:_; (0.00s)
    --- PASS: TestCSSInline/--foo:; (0.00s)
    --- PASS: TestCSSInline/--foo:_initial_; (0.00s)
    --- PASS: TestCSSInline/color=blue; (0.00s)
    --- PASS: TestCSSInline/x:_white_,_white (0.00s)
    --- PASS: TestCSSInline/width:calc(0%-0px) (0.00s)
    --- PASS: TestCSSInline/width:calc(0%_-_0px) (0.00s)
    --- PASS: TestCSSInline/width:calc(calc(0%_-_0px)_+_1em) (0.00s)
    --- PASS: TestCSSInline/animation:Ident (0.00s)
    --- PASS: TestCSSInline/animation-name:Ident (0.00s)
    --- PASS: TestCSSInline/margin:_1_1; (0.00s)
    --- PASS: TestCSSInline/margin:_1_2; (0.00s)
    --- PASS: TestCSSInline/margin:_1_1_1; (0.00s)
    --- PASS: TestCSSInline/margin:_1_2_1; (0.00s)
    --- PASS: TestCSSInline/margin:_1_2_3; (0.00s)
    --- PASS: TestCSSInline/color:_rgb(255,64,64); (0.00s)
    --- PASS: TestCSSInline/color:_rgb(256,-34,2342435); (0.00s)
    --- PASS: TestCSSInline/color:_rgb(120%,-45%,234234234%); (0.00s)
    --- PASS: TestCSSInline/color:_rgb(0,_1,_ident); (0.00s)
    --- PASS: TestCSSInline/color:_rgb(ident); (0.00s)
    --- PASS: TestCSSInline/color:_hsl(0,-1%,-1%); (0.00s)
    --- PASS: TestCSSInline/color:_hsl(-180,100%,50%); (0.00s)
    --- PASS: TestCSSInline/margin:_rgb(ident); (0.00s)
    --- PASS: TestCSSInline/filter:_progid:b().c.Alpha(rgba(x)); (0.00s)
    --- PASS: TestCSSInline/margin:_rgb((brackets)); (0.00s)
    --- PASS: TestCSSInline/background:_linear-gradient(-180deg,_#355FFF_0%,_#1F52FF_100%)_0%_0%_/_cover (0.00s)
    --- PASS: TestCSSInline/font:1em_-apple-system (0.00s)
    --- PASS: TestCSSInline/font:1em_- (0.00s)
    --- PASS: TestCSSInline/color:rgba(255,255,255,0) (0.00s)
    --- PASS: TestCSSInline/box-shadow:none (0.00s)
    --- PASS: TestCSSInline/margin:var(--a,0px) (0.00s)
    --- PASS: TestCSSInline/FONT-FAMILY:_ru" (0.00s)
    --- PASS: TestCSSInline/d:hsl(0033333333333333333333333333333333333333333333333333333333333333333333333333333200,040000199823736,2444) (0.00s)
    --- PASS: TestCSSInline/d:hsl(0033333333333333333333333333333333333333333333333333333333333333333333333333333200%,040000199823736,2444) (0.00s)
    --- PASS: TestCSSInline/d:hsl(-360000000000000000000000000000,50%,50%) (0.00s)
    --- PASS: TestCSSInline/d:hsl(360000000000000000000000000000,50%,50%) (0.00s)
    --- PASS: TestCSSInline/background:none,,,,,,,,,,,,,,,#00ff00 (0.00s)
    --- PASS: TestCSSInline/background:rgba(100%) (0.00s)
=== RUN   TestCSSKeepCSS2
=== RUN   TestCSSKeepCSS2/margin:5000
=== RUN   TestCSSKeepCSS2/margin:5000%
=== RUN   TestCSSKeepCSS2/margin:5000em
=== RUN   TestCSSKeepCSS2/color:transparent
=== RUN   TestCSSKeepCSS2/background-color:transparent
--- PASS: TestCSSKeepCSS2 (0.00s)
    --- PASS: TestCSSKeepCSS2/margin:5000 (0.00s)
    --- PASS: TestCSSKeepCSS2/margin:5000% (0.00s)
    --- PASS: TestCSSKeepCSS2/margin:5000em (0.00s)
    --- PASS: TestCSSKeepCSS2/color:transparent (0.00s)
    --- PASS: TestCSSKeepCSS2/background-color:transparent (0.00s)
=== RUN   TestReaderErrors
--- PASS: TestReaderErrors (0.00s)
=== RUN   TestWriterErrors
=== RUN   TestWriterErrors/@import_'file'_[0_2]
=== RUN   TestWriterErrors/@import_'file'_[0_2]#01
=== RUN   TestWriterErrors/@media_all{}_[0_2_3_4]
=== RUN   TestWriterErrors/@media_all{}_[0_2_3_4]#01
=== RUN   TestWriterErrors/@media_all{}_[0_2_3_4]#02
=== RUN   TestWriterErrors/@media_all{}_[0_2_3_4]#03
=== RUN   TestWriterErrors/a[id^="L"]{margin:2in!important;color:red}_[0_4_6_7_8_9_10_11]
=== RUN   TestWriterErrors/a[id^="L"]{margin:2in!important;color:red}_[0_4_6_7_8_9_10_11]#01
=== RUN   TestWriterErrors/a[id^="L"]{margin:2in!important;color:red}_[0_4_6_7_8_9_10_11]#02
=== RUN   TestWriterErrors/a[id^="L"]{margin:2in!important;color:red}_[0_4_6_7_8_9_10_11]#03
=== RUN   TestWriterErrors/a[id^="L"]{margin:2in!important;color:red}_[0_4_6_7_8_9_10_11]#04
=== RUN   TestWriterErrors/a[id^="L"]{margin:2in!important;color:red}_[0_4_6_7_8_9_10_11]#05
=== RUN   TestWriterErrors/a[id^="L"]{margin:2in!important;color:red}_[0_4_6_7_8_9_10_11]#06
=== RUN   TestWriterErrors/a[id^="L"]{margin:2in!important;color:red}_[0_4_6_7_8_9_10_11]#07
=== RUN   TestWriterErrors/a{color:rgb(255,0,0)}_[4]
=== RUN   TestWriterErrors/a{color:rgb(255,255,255)}_[4]
=== RUN   TestWriterErrors/a{color:hsl(0,100%,50%)}_[4]
=== RUN   TestWriterErrors/a{color:hsl(360,100%,100%)}_[4]
=== RUN   TestWriterErrors/a{color:f(arg)}_[4]
=== RUN   TestWriterErrors/<!--_[0]
=== RUN   TestWriterErrors//*!comment*/_[0_1_2]
=== RUN   TestWriterErrors//*!comment*/_[0_1_2]#01
=== RUN   TestWriterErrors//*!comment*/_[0_1_2]#02
=== RUN   TestWriterErrors/a{--var:val}_[2_3_4]
=== RUN   TestWriterErrors/a{--var:val}_[2_3_4]#01
=== RUN   TestWriterErrors/a{--var:val}_[2_3_4]#02
=== RUN   TestWriterErrors/a{*color:0}_[2_3]
=== RUN   TestWriterErrors/a{*color:0}_[2_3]#01
=== RUN   TestWriterErrors/a{color:0;baddecl_5}_[5]
=== RUN   TestWriterErrors/a[id="x"_i],b{color:0}_[5_8]
=== RUN   TestWriterErrors/a[id="x"_i],b{color:0}_[5_8]#01
=== RUN   TestWriterErrors/a{color:()!important}_[4_6]
=== RUN   TestWriterErrors/a{color:()!important}_[4_6]#01
=== RUN   TestWriterErrors/a{margin:5_4}_[5]
=== RUN   TestWriterErrors/a{margin=5}_[2_3]
=== RUN   TestWriterErrors/a{margin=5}_[2_3]#01
=== RUN   TestWriterErrors/a;_[0]
=== RUN   TestWriterErrors/a{000}_[2]
--- PASS: TestWriterErrors (0.00s)
    --- PASS: TestWriterErrors/@import_'file'_[0_2] (0.00s)
    --- PASS: TestWriterErrors/@import_'file'_[0_2]#01 (0.00s)
    --- PASS: TestWriterErrors/@media_all{}_[0_2_3_4] (0.00s)
    --- PASS: TestWriterErrors/@media_all{}_[0_2_3_4]#01 (0.00s)
    --- PASS: TestWriterErrors/@media_all{}_[0_2_3_4]#02 (0.00s)
    --- PASS: TestWriterErrors/@media_all{}_[0_2_3_4]#03 (0.00s)
    --- PASS: TestWriterErrors/a[id^="L"]{margin:2in!important;color:red}_[0_4_6_7_8_9_10_11] (0.00s)
    --- PASS: TestWriterErrors/a[id^="L"]{margin:2in!important;color:red}_[0_4_6_7_8_9_10_11]#01 (0.00s)
    --- PASS: TestWriterErrors/a[id^="L"]{margin:2in!important;color:red}_[0_4_6_7_8_9_10_11]#02 (0.00s)
    --- PASS: TestWriterErrors/a[id^="L"]{margin:2in!important;color:red}_[0_4_6_7_8_9_10_11]#03 (0.00s)
    --- PASS: TestWriterErrors/a[id^="L"]{margin:2in!important;color:red}_[0_4_6_7_8_9_10_11]#04 (0.00s)
    --- PASS: TestWriterErrors/a[id^="L"]{margin:2in!important;color:red}_[0_4_6_7_8_9_10_11]#05 (0.00s)
    --- PASS: TestWriterErrors/a[id^="L"]{margin:2in!important;color:red}_[0_4_6_7_8_9_10_11]#06 (0.00s)
    --- PASS: TestWriterErrors/a[id^="L"]{margin:2in!important;color:red}_[0_4_6_7_8_9_10_11]#07 (0.00s)
    --- PASS: TestWriterErrors/a{color:rgb(255,0,0)}_[4] (0.00s)
    --- PASS: TestWriterErrors/a{color:rgb(255,255,255)}_[4] (0.00s)
    --- PASS: TestWriterErrors/a{color:hsl(0,100%,50%)}_[4] (0.00s)
    --- PASS: TestWriterErrors/a{color:hsl(360,100%,100%)}_[4] (0.00s)
    --- PASS: TestWriterErrors/a{color:f(arg)}_[4] (0.00s)
    --- PASS: TestWriterErrors/<!--_[0] (0.00s)
    --- PASS: TestWriterErrors//*!comment*/_[0_1_2] (0.00s)
    --- PASS: TestWriterErrors//*!comment*/_[0_1_2]#01 (0.00s)
    --- PASS: TestWriterErrors//*!comment*/_[0_1_2]#02 (0.00s)
    --- PASS: TestWriterErrors/a{--var:val}_[2_3_4] (0.00s)
    --- PASS: TestWriterErrors/a{--var:val}_[2_3_4]#01 (0.00s)
    --- PASS: TestWriterErrors/a{--var:val}_[2_3_4]#02 (0.00s)
    --- PASS: TestWriterErrors/a{*color:0}_[2_3] (0.00s)
    --- PASS: TestWriterErrors/a{*color:0}_[2_3]#01 (0.00s)
    --- PASS: TestWriterErrors/a{color:0;baddecl_5}_[5] (0.00s)
    --- PASS: TestWriterErrors/a[id="x"_i],b{color:0}_[5_8] (0.00s)
    --- PASS: TestWriterErrors/a[id="x"_i],b{color:0}_[5_8]#01 (0.00s)
    --- PASS: TestWriterErrors/a{color:()!important}_[4_6] (0.00s)
    --- PASS: TestWriterErrors/a{color:()!important}_[4_6]#01 (0.00s)
    --- PASS: TestWriterErrors/a{margin:5_4}_[5] (0.00s)
    --- PASS: TestWriterErrors/a{margin=5}_[2_3] (0.00s)
    --- PASS: TestWriterErrors/a{margin=5}_[2_3]#01 (0.00s)
    --- PASS: TestWriterErrors/a;_[0] (0.00s)
    --- PASS: TestWriterErrors/a{000}_[2] (0.00s)
PASS
ok  	github.com/tdewolff/minify/v2/css	0.006s
=== RUN   TestBuffer
--- PASS: TestBuffer (0.00s)
=== RUN   TestHTML
=== RUN   TestHTML/html
=== RUN   TestHTML/<!DOCTYPE_html_PUBLIC_"-//W3C//DTD_XHTML+RDFa_1.0//EN"_"http://www.w3.org/MarkUp/DTD/xhtml-rdfa-1.dtd">
=== RUN   TestHTML/<!--_comment_-->
=== RUN   TestHTML/<!--#_SSI_Tag_-->
=== RUN   TestHTML/<style><!--\ncss\n--></style>
=== RUN   TestHTML/<style>&</style>
=== RUN   TestHTML/<html><head></head><body>x</body></html>
=== RUN   TestHTML/<meta_http-equiv="content-type"_content="text/html;_charset=utf-8">
=== RUN   TestHTML/<meta_http-equiv="Content-Type"_content="text/html;_charset=UTF-8"_/>
=== RUN   TestHTML/<meta_http-equiv="_content-type_"_content="_text/html;__charset=utf-8_">
=== RUN   TestHTML/<meta_http-equiv="Content-Security-Policy"_content="default-src_'self';_img-src_https://*;_child-src_'none';">
=== RUN   TestHTML/<meta_name="keywords"_content="a,_b">
=== RUN   TestHTML/<meta_name="viewport"_content="width_=_996"_/>
=== RUN   TestHTML/<span_attr="test"></span>
=== RUN   TestHTML/<span_attr='test&apos;test'></span>
=== RUN   TestHTML/<span_attr="test&quot;test"></span>
=== RUN   TestHTML/<span_attr='test""&apos;&amp;test'></span>
=== RUN   TestHTML/<span_attr="test/test"></span>
=== RUN   TestHTML/<span_attr="test/"></span>
=== RUN   TestHTML/<span>&amp;</span>
=== RUN   TestHTML/<span>&lt;</span>
=== RUN   TestHTML/<span>&gt;</span>
=== RUN   TestHTML/<code>&quot;&rsquor;</code>
=== RUN   TestHTML/<small>&#160;</small>
=== RUN   TestHTML/<span_name="&lt;&apos;">a</span>
=== RUN   TestHTML/<span_clear=none_method=GET></span>
=== RUN   TestHTML/<span_onload="javascript:x;"></span>
=== RUN   TestHTML/<span_selected="selected"></span>
=== RUN   TestHTML/<noscript><html><img_id="x"></noscript>
=== RUN   TestHTML/<body_id="main"></body>
=== RUN   TestHTML/<link_href="data:text/plain,_data">
=== RUN   TestHTML/<svg_width="100"_height="100"><circle_cx="50"_cy="50"_r="40"_stroke="green"_stroke-width="4"_fill="yellow"_/></svg>
=== RUN   TestHTML/<span_></span>
=== RUN   TestHTML/</span_>
=== RUN   TestHTML/<meta_name=viewport_content="width=0.1,_initial-scale=1.0_,_maximum-scale=1000">
=== RUN   TestHTML/<br/>
=== RUN   TestHTML/<input_type="radio"_value="">
=== RUN   TestHTML/<input_type="radio"_value="on">
=== RUN   TestHTML/<input_type="text"_value="">
=== RUN   TestHTML/<a_rel="noopener">
=== RUN   TestHTML/<a_rel="_noopener__external_">
=== RUN   TestHTML/<script_style="css">js</script>
=== RUN   TestHTML/<script_type="text/javascript">js</script>
=== RUN   TestHTML/<script_type="application/javascript">js</script>
=== RUN   TestHTML/<meta_http-equiv="content-type"_content="text/plain,_text/html">
=== RUN   TestHTML/<meta_property="rdfa"_content="data">
=== RUN   TestHTML/<span_attr=""></span>
=== RUN   TestHTML/<code>x</code>
=== RUN   TestHTML/<p></p><p></p>
=== RUN   TestHTML/<ul><li></li>_<li></li></ul>
=== RUN   TestHTML/<p></p><a></a>
=== RUN   TestHTML/<p></p>x<a></a>
=== RUN   TestHTML/<span_style=>
=== RUN   TestHTML/<button_onclick=>
=== RUN   TestHTML/cats__and__dogs_
=== RUN   TestHTML/_<div>_<i>_test_</i>_<b>_test_</b>_</div>_
=== RUN   TestHTML/<strong>x_</strong>y
=== RUN   TestHTML/<strong>x_</strong>_y
=== RUN   TestHTML/<strong>x_</strong>_y#01
=== RUN   TestHTML/<p>x_</p>y
=== RUN   TestHTML/x_<p>y</p>
=== RUN   TestHTML/_<!doctype_html>_<!--comment-->_<html>_<body><p></p></body></html>_
=== RUN   TestHTML/<p>x<br>_y
=== RUN   TestHTML/<p>x_</b>_<b>_y
=== RUN   TestHTML/a_<code></code>_b
=== RUN   TestHTML/a_<code>code</code>_b
=== RUN   TestHTML/a_<code>_code_</code>_b
=== RUN   TestHTML/a_<script>script</script>_b
=== RUN   TestHTML/text_<!--comment-->_text
=== RUN   TestHTML/abc_</body>_def
=== RUN   TestHTML/<x>_<!--y-->_</x>
=== RUN   TestHTML/a_<template>_b_</template>_c
=== RUN   TestHTML/<p_class="__name__">
=== RUN   TestHTML/<p_class="__name__other__">
=== RUN   TestHTML/<p_onclick="__javascript:lala__">
=== RUN   TestHTML/<p_url="http://test">
=== RUN   TestHTML/a<span>_<img>_</span>b
=== RUN   TestHTML/a_<span>_<img>_</span>b
=== RUN   TestHTML/a<picture>_<img>_</picture>b
=== RUN   TestHTML/a_<picture>_<img>_</picture>b
=== RUN   TestHTML/<input_placeholder="_a_"_value="_b_">
=== RUN   TestHTML/<DIV_TITLE="blah">boo</DIV>
=== RUN   TestHTML/<p_title_____=______"bar">foo</p>
=== RUN   TestHTML/<p_class="_foo______">foo_bar_baz</p>
=== RUN   TestHTML/<input_maxlength="_____5_">
=== RUN   TestHTML/<input_type="text">
=== RUN   TestHTML/<form_method="get">
=== RUN   TestHTML/<script_language="Javascript">alert(1)</script>
=== RUN   TestHTML/<script></script>
=== RUN   TestHTML/<p_onclick="_JavaScript:_x">x</p>
=== RUN   TestHTML/<span_Selected="selected"></span>
=== RUN   TestHTML/<table><thead><tr><th>foo</th><th>bar</th></tr></thead><tfoot><tr><th>baz</th><th>qux</th></tr></tfoot><tbody><tr><td>boo</td><td>moo</td></tr></tbody></table>
=== RUN   TestHTML/<select><option>foo</option><option>bar</option></select>
=== RUN   TestHTML/<select><optgroup><option>foo</option></optgroup><optgroup><option>bar</option></optgroup><option>zoo</option></select>
=== RUN   TestHTML/<select>text<option>foo</option>text<optgroup>text<option>bar</option>text</optgroup>text</select>
=== RUN   TestHTML/<meta_name="keywords"_content="A,_B">
=== RUN   TestHTML/<iframe><html>_<p>_x_</p>_</html></iframe>
=== RUN   TestHTML/<math>_&int;_a_^b^{f(x)<over>1+x}_dx_</math>
=== RUN   TestHTML/<script_language="x"_charset="x"_src="y"></script>
=== RUN   TestHTML/<style_media="all">x</style>
=== RUN   TestHTML/<a_id="abc"_name="abc">y</a>
=== RUN   TestHTML/<a_name="abc"_id="abc">y</a>
=== RUN   TestHTML/<a_id=""_value="">y</a>
=== RUN   TestHTML/<span_style="font-family:&quot;Helvetica_Neue&quot;,&quot;Helvetica&quot;,Helvetica,Arial,sans-serif">text</span>
=== RUN   TestHTML/<meta_e_t_n_content=ful><a_b
=== RUN   TestHTML/<img_alt=a'b="">
=== RUN   TestHTML/</b
=== RUN   TestHTML/<title></
=== RUN   TestHTML/<svg_<
=== RUN   TestHTML/<svg_"
=== RUN   TestHTML/<svg></
=== RUN   TestHTML/<script><!--<
=== RUN   TestHTML/<svg_id="1"></svg>
=== RUN   TestHTML/<pre>_<x>_a__b_</x>_</pre>
=== RUN   TestHTML/text_<progress></progress>_text
=== RUN   TestHTML/text_<img>_text
=== RUN   TestHTML/<p>text</p><br>text
=== RUN   TestHTML/<amp-analytics_type=adobeanalytics_nativeConfig>
=== RUN   TestHTML/<input_title=""><input_lang="">
=== RUN   TestHTML/<span_translate="no">
=== RUN   TestHTML/<i_class="fas">_</i>_Text
=== RUN   TestHTML/<i_class="fas"></i>_Text
=== RUN   TestHTML/a_<span></span>_b
=== RUN   TestHTML/<canvas><p>test</p></canvas>
--- PASS: TestHTML (0.00s)
    --- PASS: TestHTML/html (0.00s)
    --- PASS: TestHTML/<!DOCTYPE_html_PUBLIC_"-//W3C//DTD_XHTML+RDFa_1.0//EN"_"http://www.w3.org/MarkUp/DTD/xhtml-rdfa-1.dtd"> (0.00s)
    --- PASS: TestHTML/<!--_comment_--> (0.00s)
    --- PASS: TestHTML/<!--#_SSI_Tag_--> (0.00s)
    --- PASS: TestHTML/<style><!--\ncss\n--></style> (0.00s)
    --- PASS: TestHTML/<style>&</style> (0.00s)
    --- PASS: TestHTML/<html><head></head><body>x</body></html> (0.00s)
    --- PASS: TestHTML/<meta_http-equiv="content-type"_content="text/html;_charset=utf-8"> (0.00s)
    --- PASS: TestHTML/<meta_http-equiv="Content-Type"_content="text/html;_charset=UTF-8"_/> (0.00s)
    --- PASS: TestHTML/<meta_http-equiv="_content-type_"_content="_text/html;__charset=utf-8_"> (0.00s)
    --- PASS: TestHTML/<meta_http-equiv="Content-Security-Policy"_content="default-src_'self';_img-src_https://*;_child-src_'none';"> (0.00s)
    --- PASS: TestHTML/<meta_name="keywords"_content="a,_b"> (0.00s)
    --- PASS: TestHTML/<meta_name="viewport"_content="width_=_996"_/> (0.00s)
    --- PASS: TestHTML/<span_attr="test"></span> (0.00s)
    --- PASS: TestHTML/<span_attr='test&apos;test'></span> (0.00s)
    --- PASS: TestHTML/<span_attr="test&quot;test"></span> (0.00s)
    --- PASS: TestHTML/<span_attr='test""&apos;&amp;test'></span> (0.00s)
    --- PASS: TestHTML/<span_attr="test/test"></span> (0.00s)
    --- PASS: TestHTML/<span_attr="test/"></span> (0.00s)
    --- PASS: TestHTML/<span>&amp;</span> (0.00s)
    --- PASS: TestHTML/<span>&lt;</span> (0.00s)
    --- PASS: TestHTML/<span>&gt;</span> (0.00s)
    --- PASS: TestHTML/<code>&quot;&rsquor;</code> (0.00s)
    --- PASS: TestHTML/<small>&#160;</small> (0.00s)
    --- PASS: TestHTML/<span_name="&lt;&apos;">a</span> (0.00s)
    --- PASS: TestHTML/<span_clear=none_method=GET></span> (0.00s)
    --- PASS: TestHTML/<span_onload="javascript:x;"></span> (0.00s)
    --- PASS: TestHTML/<span_selected="selected"></span> (0.00s)
    --- PASS: TestHTML/<noscript><html><img_id="x"></noscript> (0.00s)
    --- PASS: TestHTML/<body_id="main"></body> (0.00s)
    --- PASS: TestHTML/<link_href="data:text/plain,_data"> (0.00s)
    --- PASS: TestHTML/<svg_width="100"_height="100"><circle_cx="50"_cy="50"_r="40"_stroke="green"_stroke-width="4"_fill="yellow"_/></svg> (0.00s)
    --- PASS: TestHTML/<span_></span> (0.00s)
    --- PASS: TestHTML/</span_> (0.00s)
    --- PASS: TestHTML/<meta_name=viewport_content="width=0.1,_initial-scale=1.0_,_maximum-scale=1000"> (0.00s)
    --- PASS: TestHTML/<br/> (0.00s)
    --- PASS: TestHTML/<input_type="radio"_value=""> (0.00s)
    --- PASS: TestHTML/<input_type="radio"_value="on"> (0.00s)
    --- PASS: TestHTML/<input_type="text"_value=""> (0.00s)
    --- PASS: TestHTML/<a_rel="noopener"> (0.00s)
    --- PASS: TestHTML/<a_rel="_noopener__external_"> (0.00s)
    --- PASS: TestHTML/<script_style="css">js</script> (0.00s)
    --- PASS: TestHTML/<script_type="text/javascript">js</script> (0.00s)
    --- PASS: TestHTML/<script_type="application/javascript">js</script> (0.00s)
    --- PASS: TestHTML/<meta_http-equiv="content-type"_content="text/plain,_text/html"> (0.00s)
    --- PASS: TestHTML/<meta_property="rdfa"_content="data"> (0.00s)
    --- PASS: TestHTML/<span_attr=""></span> (0.00s)
    --- PASS: TestHTML/<code>x</code> (0.00s)
    --- PASS: TestHTML/<p></p><p></p> (0.00s)
    --- PASS: TestHTML/<ul><li></li>_<li></li></ul> (0.00s)
    --- PASS: TestHTML/<p></p><a></a> (0.00s)
    --- PASS: TestHTML/<p></p>x<a></a> (0.00s)
    --- PASS: TestHTML/<span_style=> (0.00s)
    --- PASS: TestHTML/<button_onclick=> (0.00s)
    --- PASS: TestHTML/cats__and__dogs_ (0.00s)
    --- PASS: TestHTML/_<div>_<i>_test_</i>_<b>_test_</b>_</div>_ (0.00s)
    --- PASS: TestHTML/<strong>x_</strong>y (0.00s)
    --- PASS: TestHTML/<strong>x_</strong>_y (0.00s)
    --- PASS: TestHTML/<strong>x_</strong>_y#01 (0.00s)
    --- PASS: TestHTML/<p>x_</p>y (0.00s)
    --- PASS: TestHTML/x_<p>y</p> (0.00s)
    --- PASS: TestHTML/_<!doctype_html>_<!--comment-->_<html>_<body><p></p></body></html>_ (0.00s)
    --- PASS: TestHTML/<p>x<br>_y (0.00s)
    --- PASS: TestHTML/<p>x_</b>_<b>_y (0.00s)
    --- PASS: TestHTML/a_<code></code>_b (0.00s)
    --- PASS: TestHTML/a_<code>code</code>_b (0.00s)
    --- PASS: TestHTML/a_<code>_code_</code>_b (0.00s)
    --- PASS: TestHTML/a_<script>script</script>_b (0.00s)
    --- PASS: TestHTML/text_<!--comment-->_text (0.00s)
    --- PASS: TestHTML/abc_</body>_def (0.00s)
    --- PASS: TestHTML/<x>_<!--y-->_</x> (0.00s)
    --- PASS: TestHTML/a_<template>_b_</template>_c (0.00s)
    --- PASS: TestHTML/<p_class="__name__"> (0.00s)
    --- PASS: TestHTML/<p_class="__name__other__"> (0.00s)
    --- PASS: TestHTML/<p_onclick="__javascript:lala__"> (0.00s)
    --- PASS: TestHTML/<p_url="http://test"> (0.00s)
    --- PASS: TestHTML/a<span>_<img>_</span>b (0.00s)
    --- PASS: TestHTML/a_<span>_<img>_</span>b (0.00s)
    --- PASS: TestHTML/a<picture>_<img>_</picture>b (0.00s)
    --- PASS: TestHTML/a_<picture>_<img>_</picture>b (0.00s)
    --- PASS: TestHTML/<input_placeholder="_a_"_value="_b_"> (0.00s)
    --- PASS: TestHTML/<DIV_TITLE="blah">boo</DIV> (0.00s)
    --- PASS: TestHTML/<p_title_____=______"bar">foo</p> (0.00s)
    --- PASS: TestHTML/<p_class="_foo______">foo_bar_baz</p> (0.00s)
    --- PASS: TestHTML/<input_maxlength="_____5_"> (0.00s)
    --- PASS: TestHTML/<input_type="text"> (0.00s)
    --- PASS: TestHTML/<form_method="get"> (0.00s)
    --- PASS: TestHTML/<script_language="Javascript">alert(1)</script> (0.00s)
    --- PASS: TestHTML/<script></script> (0.00s)
    --- PASS: TestHTML/<p_onclick="_JavaScript:_x">x</p> (0.00s)
    --- PASS: TestHTML/<span_Selected="selected"></span> (0.00s)
    --- PASS: TestHTML/<table><thead><tr><th>foo</th><th>bar</th></tr></thead><tfoot><tr><th>baz</th><th>qux</th></tr></tfoot><tbody><tr><td>boo</td><td>moo</td></tr></tbody></table> (0.00s)
    --- PASS: TestHTML/<select><option>foo</option><option>bar</option></select> (0.00s)
    --- PASS: TestHTML/<select><optgroup><option>foo</option></optgroup><optgroup><option>bar</option></optgroup><option>zoo</option></select> (0.00s)
    --- PASS: TestHTML/<select>text<option>foo</option>text<optgroup>text<option>bar</option>text</optgroup>text</select> (0.00s)
    --- PASS: TestHTML/<meta_name="keywords"_content="A,_B"> (0.00s)
    --- PASS: TestHTML/<iframe><html>_<p>_x_</p>_</html></iframe> (0.00s)
    --- PASS: TestHTML/<math>_&int;_a_^b^{f(x)<over>1+x}_dx_</math> (0.00s)
    --- PASS: TestHTML/<script_language="x"_charset="x"_src="y"></script> (0.00s)
    --- PASS: TestHTML/<style_media="all">x</style> (0.00s)
    --- PASS: TestHTML/<a_id="abc"_name="abc">y</a> (0.00s)
    --- PASS: TestHTML/<a_name="abc"_id="abc">y</a> (0.00s)
    --- PASS: TestHTML/<a_id=""_value="">y</a> (0.00s)
    --- PASS: TestHTML/<span_style="font-family:&quot;Helvetica_Neue&quot;,&quot;Helvetica&quot;,Helvetica,Arial,sans-serif">text</span> (0.00s)
    --- PASS: TestHTML/<meta_e_t_n_content=ful><a_b (0.00s)
    --- PASS: TestHTML/<img_alt=a'b=""> (0.00s)
    --- PASS: TestHTML/</b (0.00s)
    --- PASS: TestHTML/<title></ (0.00s)
    --- PASS: TestHTML/<svg_< (0.00s)
    --- PASS: TestHTML/<svg_" (0.00s)
    --- PASS: TestHTML/<svg></ (0.00s)
    --- PASS: TestHTML/<script><!--< (0.00s)
    --- PASS: TestHTML/<svg_id="1"></svg> (0.00s)
    --- PASS: TestHTML/<pre>_<x>_a__b_</x>_</pre> (0.00s)
    --- PASS: TestHTML/text_<progress></progress>_text (0.00s)
    --- PASS: TestHTML/text_<img>_text (0.00s)
    --- PASS: TestHTML/<p>text</p><br>text (0.00s)
    --- PASS: TestHTML/<amp-analytics_type=adobeanalytics_nativeConfig> (0.00s)
    --- PASS: TestHTML/<input_title=""><input_lang=""> (0.00s)
    --- PASS: TestHTML/<span_translate="no"> (0.00s)
    --- PASS: TestHTML/<i_class="fas">_</i>_Text (0.00s)
    --- PASS: TestHTML/<i_class="fas"></i>_Text (0.00s)
    --- PASS: TestHTML/a_<span></span>_b (0.00s)
    --- PASS: TestHTML/<canvas><p>test</p></canvas> (0.00s)
=== RUN   TestHTMLCSSJS
=== RUN   TestHTMLCSSJS/<script>var_a="<\/script>"</script>
=== RUN   TestHTMLCSSJS/<script>var_a="</scr"+"ipt>"</script>
=== RUN   TestHTMLCSSJS/<div_style="font-family:_Arial,_&#39;sans-serif&#39;;_font-size:_22px;">
=== RUN   TestHTMLCSSJS/<style_amp-boilerplate>body{-webkit-animation:-amp-start_8s____steps(1,end)_0s_1_normal_both;}</style>
--- PASS: TestHTMLCSSJS (0.00s)
    --- PASS: TestHTMLCSSJS/<script>var_a="<\/script>"</script> (0.00s)
    --- PASS: TestHTMLCSSJS/<script>var_a="</scr"+"ipt>"</script> (0.00s)
    --- PASS: TestHTMLCSSJS/<div_style="font-family:_Arial,_&#39;sans-serif&#39;;_font-size:_22px;"> (0.00s)
    --- PASS: TestHTMLCSSJS/<style_amp-boilerplate>body{-webkit-animation:-amp-start_8s____steps(1,end)_0s_1_normal_both;}</style> (0.00s)
=== RUN   TestHTMLKeepEndTags
=== RUN   TestHTMLKeepEndTags/<p></p><p></p>
=== RUN   TestHTMLKeepEndTags/<ul><li></li><li></li></ul>
--- PASS: TestHTMLKeepEndTags (0.00s)
    --- PASS: TestHTMLKeepEndTags/<p></p><p></p> (0.00s)
    --- PASS: TestHTMLKeepEndTags/<ul><li></li><li></li></ul> (0.00s)
=== RUN   TestHTMLKeepConditionalComments
=== RUN   TestHTMLKeepConditionalComments/<!--[if_IE_6]>_<b>_</b>_<![endif]-->
=== RUN   TestHTMLKeepConditionalComments/<![if_IE_6]>_<b>_</b>_<![endif]>
=== RUN   TestHTMLKeepConditionalComments/<!--[if_IE_6]-->_<b>_</b>_<!--[endif]-->
=== RUN   TestHTMLKeepConditionalComments/<!--[if_!mso]><!-->_<b>_</b>_<!--<![endif]-->
=== RUN   TestHTMLKeepConditionalComments/<!--[if_gt_IE_6]><!-->_<b>_</b>_<![endif]-->
--- PASS: TestHTMLKeepConditionalComments (0.00s)
    --- PASS: TestHTMLKeepConditionalComments/<!--[if_IE_6]>_<b>_</b>_<![endif]--> (0.00s)
    --- PASS: TestHTMLKeepConditionalComments/<![if_IE_6]>_<b>_</b>_<![endif]> (0.00s)
    --- PASS: TestHTMLKeepConditionalComments/<!--[if_IE_6]-->_<b>_</b>_<!--[endif]--> (0.00s)
    --- PASS: TestHTMLKeepConditionalComments/<!--[if_!mso]><!-->_<b>_</b>_<!--<![endif]--> (0.00s)
    --- PASS: TestHTMLKeepConditionalComments/<!--[if_gt_IE_6]><!-->_<b>_</b>_<![endif]--> (0.00s)
=== RUN   TestHTMLKeepWhitespace
=== RUN   TestHTMLKeepWhitespace/cats__and__dogs_
=== RUN   TestHTMLKeepWhitespace/_<div>_<i>_test_</i>_<b>_test_</b>_</div>_
=== RUN   TestHTMLKeepWhitespace/<strong>x_</strong>y
=== RUN   TestHTMLKeepWhitespace/<strong>x_</strong>_y
=== RUN   TestHTMLKeepWhitespace/<strong>x_</strong>_y#01
=== RUN   TestHTMLKeepWhitespace/<p>x_</p>y
=== RUN   TestHTMLKeepWhitespace/x_<p>y</p>
=== RUN   TestHTMLKeepWhitespace/_<!doctype_html>_<!--comment-->_<html>_<body><p></p></body></html>_
=== RUN   TestHTMLKeepWhitespace/<p>x<br>_y
=== RUN   TestHTMLKeepWhitespace/<p>x_</b>_<b>_y
=== RUN   TestHTMLKeepWhitespace/a_<code>code</code>_b
=== RUN   TestHTMLKeepWhitespace/a_<code></code>_b
=== RUN   TestHTMLKeepWhitespace/a_<script>script</script>_b
=== RUN   TestHTMLKeepWhitespace/text_<!--comment-->_text
=== RUN   TestHTMLKeepWhitespace/text_<!--comment-->text<!--comment-->_text
=== RUN   TestHTMLKeepWhitespace/abc_</body>_def
=== RUN   TestHTMLKeepWhitespace/<x>_<!--y-->_</x>
=== RUN   TestHTMLKeepWhitespace/<style>lala{color:red}</style>
=== RUN   TestHTMLKeepWhitespace/<li>one_</li>_<li>two
--- PASS: TestHTMLKeepWhitespace (0.00s)
    --- PASS: TestHTMLKeepWhitespace/cats__and__dogs_ (0.00s)
    --- PASS: TestHTMLKeepWhitespace/_<div>_<i>_test_</i>_<b>_test_</b>_</div>_ (0.00s)
    --- PASS: TestHTMLKeepWhitespace/<strong>x_</strong>y (0.00s)
    --- PASS: TestHTMLKeepWhitespace/<strong>x_</strong>_y (0.00s)
    --- PASS: TestHTMLKeepWhitespace/<strong>x_</strong>_y#01 (0.00s)
    --- PASS: TestHTMLKeepWhitespace/<p>x_</p>y (0.00s)
    --- PASS: TestHTMLKeepWhitespace/x_<p>y</p> (0.00s)
    --- PASS: TestHTMLKeepWhitespace/_<!doctype_html>_<!--comment-->_<html>_<body><p></p></body></html>_ (0.00s)
    --- PASS: TestHTMLKeepWhitespace/<p>x<br>_y (0.00s)
    --- PASS: TestHTMLKeepWhitespace/<p>x_</b>_<b>_y (0.00s)
    --- PASS: TestHTMLKeepWhitespace/a_<code>code</code>_b (0.00s)
    --- PASS: TestHTMLKeepWhitespace/a_<code></code>_b (0.00s)
    --- PASS: TestHTMLKeepWhitespace/a_<script>script</script>_b (0.00s)
    --- PASS: TestHTMLKeepWhitespace/text_<!--comment-->_text (0.00s)
    --- PASS: TestHTMLKeepWhitespace/text_<!--comment-->text<!--comment-->_text (0.00s)
    --- PASS: TestHTMLKeepWhitespace/abc_</body>_def (0.00s)
    --- PASS: TestHTMLKeepWhitespace/<x>_<!--y-->_</x> (0.00s)
    --- PASS: TestHTMLKeepWhitespace/<style>lala{color:red}</style> (0.00s)
    --- PASS: TestHTMLKeepWhitespace/<li>one_</li>_<li>two (0.00s)
=== RUN   TestHTMLKeepQuotes
=== RUN   TestHTMLKeepQuotes/<p_attr="test">
--- PASS: TestHTMLKeepQuotes (0.00s)
    --- PASS: TestHTMLKeepQuotes/<p_attr="test"> (0.00s)
=== RUN   TestHTMLURL
=== RUN   TestHTMLURL/http://example.com/
=== RUN   TestHTMLURL/https://example.com/
=== RUN   TestHTMLURL/http://example.com/#01
=== RUN   TestHTMLURL/https://example.com/#01
=== RUN   TestHTMLURL/http://example.com/#02
=== RUN   TestHTMLURL/http://example.com/#03
=== RUN   TestHTMLURL/http://example.com/#04
=== RUN   TestHTMLURL/http://example.com/#05
=== RUN   TestHTMLURL/https://example.com/#02
=== RUN   TestHTMLURL/http://example.com/#06
=== RUN   TestHTMLURL/https://example.com/#03
--- PASS: TestHTMLURL (0.00s)
    --- PASS: TestHTMLURL/http://example.com/ (0.00s)
    --- PASS: TestHTMLURL/https://example.com/ (0.00s)
    --- PASS: TestHTMLURL/http://example.com/#01 (0.00s)
    --- PASS: TestHTMLURL/https://example.com/#01 (0.00s)
    --- PASS: TestHTMLURL/http://example.com/#02 (0.00s)
    --- PASS: TestHTMLURL/http://example.com/#03 (0.00s)
    --- PASS: TestHTMLURL/http://example.com/#04 (0.00s)
    --- PASS: TestHTMLURL/http://example.com/#05 (0.00s)
    --- PASS: TestHTMLURL/https://example.com/#02 (0.00s)
    --- PASS: TestHTMLURL/http://example.com/#06 (0.00s)
    --- PASS: TestHTMLURL/https://example.com/#03 (0.00s)
=== RUN   TestSpecialTagClosing
--- PASS: TestSpecialTagClosing (0.00s)
=== RUN   TestReaderErrors
--- PASS: TestReaderErrors (0.00s)
=== RUN   TestWriterErrors
=== RUN   TestWriterErrors/<!doctype>_[0]
=== RUN   TestWriterErrors/text_[0]
=== RUN   TestWriterErrors/<foo_attr=val>_[0_1_2_3_4_5]
=== RUN   TestWriterErrors/<foo_attr=val>_[0_1_2_3_4_5]#01
=== RUN   TestWriterErrors/<foo_attr=val>_[0_1_2_3_4_5]#02
=== RUN   TestWriterErrors/<foo_attr=val>_[0_1_2_3_4_5]#03
=== RUN   TestWriterErrors/<foo_attr=val>_[0_1_2_3_4_5]#04
=== RUN   TestWriterErrors/<foo_attr=val>_[0_1_2_3_4_5]#05
=== RUN   TestWriterErrors/</foo>_[0]
=== RUN   TestWriterErrors/<style>x</style>_[2]
=== RUN   TestWriterErrors/<textarea>x</textarea>_[2]
=== RUN   TestWriterErrors/<code>x</code>_[2]
=== RUN   TestWriterErrors/<pre>x</pre>_[2]
=== RUN   TestWriterErrors/<svg>x</svg>_[0]
=== RUN   TestWriterErrors/<math>x</math>_[0]
=== RUN   TestWriterErrors/<!--[if_IE_6]>_text_<![endif]-->_[0_1_2]
=== RUN   TestWriterErrors/<!--[if_IE_6]>_text_<![endif]-->_[0_1_2]#01
=== RUN   TestWriterErrors/<!--[if_IE_6]>_text_<![endif]-->_[0_1_2]#02
=== RUN   TestWriterErrors/<![if_IE_6]>_text_<![endif]>_[0]
--- PASS: TestWriterErrors (0.00s)
    --- PASS: TestWriterErrors/<!doctype>_[0] (0.00s)
    --- PASS: TestWriterErrors/text_[0] (0.00s)
    --- PASS: TestWriterErrors/<foo_attr=val>_[0_1_2_3_4_5] (0.00s)
    --- PASS: TestWriterErrors/<foo_attr=val>_[0_1_2_3_4_5]#01 (0.00s)
    --- PASS: TestWriterErrors/<foo_attr=val>_[0_1_2_3_4_5]#02 (0.00s)
    --- PASS: TestWriterErrors/<foo_attr=val>_[0_1_2_3_4_5]#03 (0.00s)
    --- PASS: TestWriterErrors/<foo_attr=val>_[0_1_2_3_4_5]#04 (0.00s)
    --- PASS: TestWriterErrors/<foo_attr=val>_[0_1_2_3_4_5]#05 (0.00s)
    --- PASS: TestWriterErrors/</foo>_[0] (0.00s)
    --- PASS: TestWriterErrors/<style>x</style>_[2] (0.00s)
    --- PASS: TestWriterErrors/<textarea>x</textarea>_[2] (0.00s)
    --- PASS: TestWriterErrors/<code>x</code>_[2] (0.00s)
    --- PASS: TestWriterErrors/<pre>x</pre>_[2] (0.00s)
    --- PASS: TestWriterErrors/<svg>x</svg>_[0] (0.00s)
    --- PASS: TestWriterErrors/<math>x</math>_[0] (0.00s)
    --- PASS: TestWriterErrors/<!--[if_IE_6]>_text_<![endif]-->_[0_1_2] (0.00s)
    --- PASS: TestWriterErrors/<!--[if_IE_6]>_text_<![endif]-->_[0_1_2]#01 (0.00s)
    --- PASS: TestWriterErrors/<!--[if_IE_6]>_text_<![endif]-->_[0_1_2]#02 (0.00s)
    --- PASS: TestWriterErrors/<![if_IE_6]>_text_<![endif]>_[0] (0.00s)
=== RUN   TestMinifyErrors
=== RUN   TestMinifyErrors/<style>abc</style>
=== RUN   TestMinifyErrors/<p_style="abc"/>
=== RUN   TestMinifyErrors/<p_onclick="abc"/>
=== RUN   TestMinifyErrors/<svg></svg>
=== RUN   TestMinifyErrors/<math></math>
--- PASS: TestMinifyErrors (0.00s)
    --- PASS: TestMinifyErrors/<style>abc</style> (0.00s)
    --- PASS: TestMinifyErrors/<p_style="abc"/> (0.00s)
    --- PASS: TestMinifyErrors/<p_onclick="abc"/> (0.00s)
    --- PASS: TestMinifyErrors/<svg></svg> (0.00s)
    --- PASS: TestMinifyErrors/<math></math> (0.00s)
=== RUN   TestMinifyErrorPropagation
=== RUN   TestMinifyErrorPropagation/line_<script><</script>
=== RUN   TestMinifyErrorPropagation/line_<script>_<</script>
=== RUN   TestMinifyErrorPropagation/<div_onclick='<'>
--- PASS: TestMinifyErrorPropagation (0.00s)
    --- PASS: TestMinifyErrorPropagation/line_<script><</script> (0.00s)
    --- PASS: TestMinifyErrorPropagation/line_<script>_<</script> (0.00s)
    --- PASS: TestMinifyErrorPropagation/<div_onclick='<'> (0.00s)
=== RUN   ExampleMinify_reader
--- PASS: ExampleMinify_reader (0.00s)
=== RUN   ExampleMinify_writer
--- PASS: ExampleMinify_writer (0.00s)
PASS
ok  	github.com/tdewolff/minify/v2/html	0.004s
=== RUN   TestJS
=== RUN   TestJS/#!shebang
=== RUN   TestJS//*comment*/a
=== RUN   TestJS//*!comment*/a
=== RUN   TestJS///!comment1__//!comment2_a
=== RUN   TestJS/debugger
=== RUN   TestJS/"use_strict"
=== RUN   TestJS/1.0
=== RUN   TestJS/1000
=== RUN   TestJS/1e10
=== RUN   TestJS/1e-10
=== RUN   TestJS/0b1001
=== RUN   TestJS/0o11
=== RUN   TestJS/0x0D
=== RUN   TestJS/0x0d
=== RUN   TestJS/+_+x
=== RUN   TestJS/-_-x
=== RUN   TestJS/-_+x
=== RUN   TestJS/+_++x
=== RUN   TestJS/-_--x
=== RUN   TestJS/-_++x
=== RUN   TestJS/a_+_++b
=== RUN   TestJS/a_-_--b
=== RUN   TestJS/a++_+b
=== RUN   TestJS/a--_-b
=== RUN   TestJS/a_-_++b
=== RUN   TestJS/a--_>_b
=== RUN   TestJS/(a--)_>_b
=== RUN   TestJS/a--_<_b
=== RUN   TestJS/a_<_!--b
=== RUN   TestJS/a_>_!--b
=== RUN   TestJS/!--b
=== RUN   TestJS//a/_+_b
=== RUN   TestJS//a/_instanceof_b
=== RUN   TestJS/[a]_instanceof_b
=== RUN   TestJS/let_a_=_5;a
=== RUN   TestJS/let_a_=_5,b;a,b
=== RUN   TestJS/let_a,b_=_5;a,b
=== RUN   TestJS/function_a(){}
=== RUN   TestJS/function_a(b){b}
=== RUN   TestJS/function_a(b,_c,_...d){}
=== RUN   TestJS/function_*_a(){}
=== RUN   TestJS/function_a(){};_return_5
=== RUN   TestJS/x_=_function_(){}
=== RUN   TestJS/x_=_function_a(){}
=== RUN   TestJS/x_=_function_(a){a}
=== RUN   TestJS/x_=_function_(a,_b,_...c){}
=== RUN   TestJS/x_=_function_(){};y=z
=== RUN   TestJS/return_5
=== RUN   TestJS/return_.5
=== RUN   TestJS/return-5
=== RUN   TestJS/break_a
=== RUN   TestJS/continue_a
=== RUN   TestJS/label:_b
=== RUN   TestJS/typeof_a
=== RUN   TestJS/new_RegExp()
=== RUN   TestJS/switch_(a)_{_case_b:_5;_default:_6}
=== RUN   TestJS/switch_(a)_{_case_b:_{var_c;return_c};_default:_6}
=== RUN   TestJS/switch_(a)_{_case_b:_5_}while(b);
=== RUN   TestJS/switch_(a)_{_case_"text":_5}
=== RUN   TestJS/let_a=5;switch(b){case_0:let_a=5}
=== RUN   TestJS/with_(a_=_b)_x
=== RUN   TestJS/with_(a_=_b)_{x}
=== RUN   TestJS/import_'path'
=== RUN   TestJS/import_x_from_'path'
=== RUN   TestJS/import_*_as_b_from_'path'
=== RUN   TestJS/import_{a_as_b}_from_'path'
=== RUN   TestJS/import_{a_as_b,_c}_from_'path'
=== RUN   TestJS/import_x,_*_as_b_from_'path'
=== RUN   TestJS/import_x,_{a_as_b,_c}_from_'path'
=== RUN   TestJS/export_*_from_'path'
=== RUN   TestJS/export_*_as_ns_from_'path'
=== RUN   TestJS/export_{a_as_b}_from_'path'
=== RUN   TestJS/export_{a_as_b,_c}_from_'path'
=== RUN   TestJS/export_{a_as_b,_c}
=== RUN   TestJS/export_var_a_=_b
=== RUN   TestJS/export_function_a(){}
=== RUN   TestJS/export_default_a_=_b
=== RUN   TestJS/export_default_a_=_b;c=d
=== RUN   TestJS/export_default_function_a(){};c=d
=== RUN   TestJS/!class_{}
=== RUN   TestJS/class_a_{}
=== RUN   TestJS/class_a_extends_b_{}
=== RUN   TestJS/class_a_extends(!b){}
=== RUN   TestJS/class_a_{_f(a)_{a}_}
=== RUN   TestJS/class_a_{_f(a)_{a};_static_g(b)_{b}_}
=== RUN   TestJS/for_(var_a_=_5;_a_<_10;_a++){a}
=== RUN   TestJS/for_(a,b_=_5;_a_<_10;_a++){a}
=== RUN   TestJS/async_function_f(){for_await_(var_a_of_b){a}}
=== RUN   TestJS/for_(var_a_in_b){a}
=== RUN   TestJS/for_(a_in_b){a}
=== RUN   TestJS/for_(var_a_of_b){a}
=== RUN   TestJS/for_(a_of_b){a}
=== RUN   TestJS/for_(;;){let_a;a}
=== RUN   TestJS/var_a;for(var_b;;){let_a;a++}a,b
=== RUN   TestJS/var_a;for(var_b;;){let_c_=_10;c++}a,b
=== RUN   TestJS/while(a_<_10){a}
=== RUN   TestJS/while(a_<_10){a;b}
=== RUN   TestJS/while(a_<_10){while(b);c}
=== RUN   TestJS/do_{a}_while(a_<_10)
=== RUN   TestJS/do_[a]=5;_while(a_<_10)
=== RUN   TestJS/do_[a]=5;_while(a_<_10);return_a
=== RUN   TestJS/throw_a
=== RUN   TestJS/throw_[a]
=== RUN   TestJS/try_{a}_catch_{b}
=== RUN   TestJS/try_{a}_catch(e)_{b}
=== RUN   TestJS/try_{a}_catch(e)_{b}_finally_{c}
=== RUN   TestJS/try_{a}_finally_{c}
=== RUN   TestJS/a=b;c=d
=== RUN   TestJS/0,""
=== RUN   TestJS/0,"\x7"
=== RUN   TestJS/0,"string\'string"
=== RUN   TestJS/0,'string\"string'
=== RUN   TestJS/0,'string\t\f\v\bstring'
=== RUN   TestJS/0,"string\a\c\'string"
=== RUN   TestJS/0,"string\∀string"
=== RUN   TestJS/0,"string\0\uFFFFstring"
=== RUN   TestJS/0,"string\x00\x55\x0A\x0D\x22\x27string"
=== RUN   TestJS/0,"string\000\12\015\042\47\411string"
=== RUN   TestJS/0,'string\n\rstring'
=== RUN   TestJS/0,'string\__string\_string\_string\_string\_string'
=== RUN   TestJS/0,"str1ng"_+_"str2ng"
=== RUN   TestJS/0,"str1ng"_+_"str2ng"_+_"str3ng"
=== RUN   TestJS/0,"padding"_+_this
=== RUN   TestJS/0,"<\/script>"
=== RUN   TestJS/0,"</scr"+"ipt>"
=== RUN   TestJS/0,"\""
=== RUN   TestJS/0,'\'""'
=== RUN   TestJS/0,"\"\"a'"
=== RUN   TestJS/0,"'"_+_'"'
=== RUN   TestJS/0,'"'_+_"'"
=== RUN   TestJS/x=true
=== RUN   TestJS/x=false
=== RUN   TestJS/x=false()
=== RUN   TestJS/false
=== RUN   TestJS/x=undefined
=== RUN   TestJS/x=undefined()
=== RUN   TestJS/x=undefined.a
=== RUN   TestJS/x=Infinity
=== RUN   TestJS/x=Infinity()
=== RUN   TestJS/x=2**Infinity
=== RUN   TestJS/class_a_extends_undefined_{}
=== RUN   TestJS/new_true
=== RUN   TestJS/function*a(){yield_undefined}
=== RUN   TestJS/function*a(){yield*undefined}
=== RUN   TestJS/if(a){return_b}
=== RUN   TestJS/if(a){b_=_5;return_b}
=== RUN   TestJS/if(a)
=== RUN   TestJS/if(a){}
=== RUN   TestJS/if(a)_a
=== RUN   TestJS/if(a)_b
=== RUN   TestJS/if(a,b)_c
=== RUN   TestJS/if(a){}else;
=== RUN   TestJS/if(a){}else{}
=== RUN   TestJS/if(a){}else{;}
=== RUN   TestJS/if(a){}else{b}
=== RUN   TestJS/if(a)a;else_b
=== RUN   TestJS/if(a)b;else_b
=== RUN   TestJS/if(a){b=c}else_if(d){e=f}
=== RUN   TestJS/if(a){b=c;y=z}else_if(d){e=f}
=== RUN   TestJS/if(a)while(b){c;d}else_e
=== RUN   TestJS/if(a)while(b){c}else_e
=== RUN   TestJS/if(a){_if(b)_c_}
=== RUN   TestJS/if(a){_if(b)_c_}_else_e
=== RUN   TestJS/if(a){_if(b)_c;_else_d}_else_e
=== RUN   TestJS/if(a){_if(b)_c;_else_for(x;y;z){f=g}}_else_e
=== RUN   TestJS/if(a){_if(b)_c;_else_{for(x;y;z){f=g}}}_else_e
=== RUN   TestJS/if(a)a={b};else_e
=== RUN   TestJS/if(a)_a;_else_[e]=4
=== RUN   TestJS/if(a){_a_=_b?c:function(d){d}_}_else_e
=== RUN   TestJS/if(a)while(b){if(c)d;_else_e}else_f
=== RUN   TestJS/if(a)b=c
=== RUN   TestJS/if(!a)b=c
=== RUN   TestJS/if(a||d)b=c
=== RUN   TestJS/if(a);else_b=c
=== RUN   TestJS/if(!a);else_b=c
=== RUN   TestJS/if(a)b=c;else_e
=== RUN   TestJS/if(a)b=c,f;else_e
=== RUN   TestJS/if(a){b=c}else{if(d){e=f}else{g=h}}
=== RUN   TestJS/if(a){b=c}else_if(d){e=f}else_if(g){h=i}
=== RUN   TestJS/if(a){if(b)c;else_d}else{e}
=== RUN   TestJS/if(a){if(b)c;else_d}else{d}
=== RUN   TestJS/if(a){if(b)c;else_false}else{d}
=== RUN   TestJS/if(a){if(b)c;else_d}else{false}
=== RUN   TestJS/if(a){if(b)c;else_false}else{false}
=== RUN   TestJS/if(a)return_a;else_return_b
=== RUN   TestJS/if(a)return_a;else_a++
=== RUN   TestJS/if(a)return_b;else_a++
=== RUN   TestJS/if(a)throw_b;else_a++
=== RUN   TestJS/if(a)break;else_a++
=== RUN   TestJS/if(a)return;else_return
=== RUN   TestJS/if(a)throw_a;else_throw_b
=== RUN   TestJS/if(a)return_a;else_a=b
=== RUN   TestJS/if(a){a++;return_a}else_a=b
=== RUN   TestJS/if(a){a++;return_a}else_if(b)a=b
=== RUN   TestJS/if(a){a++;return}else_a=b
=== RUN   TestJS/if(a){return}else_{a=b;while(c){}}
=== RUN   TestJS/if(a){a++;return_a}else_return
=== RUN   TestJS/if(a){a++;return_a}return
=== RUN   TestJS/if(a){return_a}return_b
=== RUN   TestJS/if(a);else_return_a;return_b
=== RUN   TestJS/if(a){return_a}b=c;return_b
=== RUN   TestJS/if(a){return}b=c;return_b
=== RUN   TestJS/if(a){return_a}b=c;return
=== RUN   TestJS/if(a){return}return
=== RUN   TestJS/if(a);else{return}return
=== RUN   TestJS/if(a){throw_a}b=c;throw_b
=== RUN   TestJS/if(a);else{throw_a}b=c;throw_b
=== RUN   TestJS/if(a)a++;else_b;if(b)b++;else_c
=== RUN   TestJS/if(a){while(b);}
=== RUN   TestJS/if(a){while(b);c}
=== RUN   TestJS/if(a){if(b){while(c);}}
=== RUN   TestJS/if(a){}else{while(b);}
=== RUN   TestJS/if(a){return_b}else{while(c);}
=== RUN   TestJS/if(a){return_b}else{while(c);d}
=== RUN   TestJS/if(!a){while(b);c}
=== RUN   TestJS/while(a){if(b)continue;if(c)continue;else_d}
=== RUN   TestJS/while(a)if(b)continue;else_c
=== RUN   TestJS/while(a)if(b)return_c;else_return_d
=== RUN   TestJS/while(a){if(b)continue;else_c}
=== RUN   TestJS/if(a){while(b)if(c)5}else{6}
=== RUN   TestJS/if(a){for(;;)if(b)break}else_c
=== RUN   TestJS/if(a){for(d_in_e)if(b)break}else_c
=== RUN   TestJS/if(a){for(d_of_e)if(b)break}else_c
=== RUN   TestJS/if(a){for(d_of_e)if(f)g()}else_c
=== RUN   TestJS/if(a){d:if(b)break}else_c
=== RUN   TestJS/if(a){with(d)if(b)break}else_c
=== RUN   TestJS/if(a)return_b;if(c)return_d;return_e
=== RUN   TestJS/if(a,b)b
=== RUN   TestJS/if(a,b)b;else_d
=== RUN   TestJS/if(a=b)a;else_b
=== RUN   TestJS/if(!a&&!b){return_true}else_if(!a||!b){return_false}return_c&&d
=== RUN   TestJS/if(!a){if(b){throw_c}else{return_c}}else{return_a}
=== RUN   TestJS/if(!a){return_y}else_if(b){if(c){return_x}}return_z
=== RUN   TestJS/var_a;var_b;a,b
=== RUN   TestJS/const_a=1;const_b=2;a,b
=== RUN   TestJS/let_a=1;let_b=2;a,b
=== RUN   TestJS/var_a;if(a)var_b;else_b
=== RUN   TestJS/var_a;if(a)var_b=5;b
=== RUN   TestJS/var_a;for(var_b=0;b;b++);a
=== RUN   TestJS/var_a=1;for(var_b=0;b;b++);a
=== RUN   TestJS/var_a=1;for(var_a;a;a++);
=== RUN   TestJS/var_a;for(var_a=1;a;a++);
=== RUN   TestJS/var_[,,a,,]=b
=== RUN   TestJS/var_[,,a,,...c]=b
=== RUN   TestJS/const_a=3;for(const_b=0;b;b++);a
=== RUN   TestJS/var_a;for(let_b=0;b;b++);a
=== RUN   TestJS/var_[a,]=[b,]
=== RUN   TestJS/var_[a,b=5,...c]=[d,e,...f]
=== RUN   TestJS/var_[a,,]=[b,,]
=== RUN   TestJS/var_{a,}=b
=== RUN   TestJS/var_{a:a}=b
=== RUN   TestJS/var_{a,b=5,...c}={d,e=7,...f}
=== RUN   TestJS/var_{[a+b]:_c}=d
=== RUN   TestJS/for(var_[a]_in_b);
=== RUN   TestJS/for(var_{a}_of_b);
=== RUN   TestJS/for(var_a_in_b);var_c
=== RUN   TestJS/for(var_a_in_b);var_c=6,d=7
=== RUN   TestJS/for(var_a=5,c=6;;);
=== RUN   TestJS/while(a);var_b;var_c
=== RUN   TestJS/while(a){d()}var_b;var_c
=== RUN   TestJS/function_a(){}var_a
=== RUN   TestJS/var_a;function_a(){}
=== RUN   TestJS/var_[a,b=5,,...c]=[d,e,...f];var_z;z
=== RUN   TestJS/var_{a,b=5,[5+8]:c,...d}={d,e,...f};var_z;z
=== RUN   TestJS/var_a=5;var_b=6;a,b
=== RUN   TestJS/var_a;var_b=6;a=7;b
=== RUN   TestJS/var_a=5;var_b=6;a=7,b
=== RUN   TestJS/var_a;var_b=6;a,b,z=7
=== RUN   TestJS/for(var_a=6,b=7;;);var_c=8;a,b,c
=== RUN   TestJS/for(var_c;b;){let_a=8;a};var_a;a
=== RUN   TestJS/for(;b;){let_a=8;a};var_a;var_b;a
=== RUN   TestJS/var_a=1,b=2;while(c);var_d=3,e=4;a,b,d,e
=== RUN   TestJS/var_z;var_[a,b=5,,...c]=[d,e,...f];z
=== RUN   TestJS/var_z;var_{a,b=5,[5+8]:c,...d}={d,e,...f};z
=== RUN   TestJS/var_z;z;var_[a,b=5,,...c]=[d,e,...f];a
=== RUN   TestJS/var_{a,b=5,[5+8]:c,d:e,...f}=z;f
=== RUN   TestJS/var_a;var_{}=b;
=== RUN   TestJS/"use_strict";var_a;var_b;b=5
=== RUN   TestJS/"use_strict";z+=6;var_a;var_b;b=5
=== RUN   TestJS/!function(){"use_strict";return_a}
=== RUN   TestJS/var_a;var{b}=c;
=== RUN   TestJS/var_a;var[b]=c;
=== RUN   TestJS/var_a;f();var_b=c;
=== RUN   TestJS/var{a}=x;f();var{b}=c;
=== RUN   TestJS/var{a}=x;f();var_d,{b}=c;
=== RUN   TestJS/var{a}=x;f();var[b]=c;
=== RUN   TestJS/var{a}=x;f();var[b,d]=c;
=== RUN   TestJS/var{a}=x;f();var[bd]=c;
=== RUN   TestJS/var{a}=x;f();var_bc=e;
=== RUN   TestJS/var{a}=x;f();var_bcd=e;
=== RUN   TestJS/var{a}=x;f();var_b,d;
=== RUN   TestJS/var{a}=x;f();var_b,d=e;
=== RUN   TestJS/var{a}=x;f();var_b=c,d=e;
=== RUN   TestJS/var{a}=x;f();var[b]=c,d=e;
=== RUN   TestJS/var_a=0;a=1
=== RUN   TestJS/var_a,b;a=b
=== RUN   TestJS/var_a,b=c;a=b
=== RUN   TestJS/var_a,b=c;b=a
=== RUN   TestJS/var{a}=f;var_b=c,d=e;
=== RUN   TestJS/var_a,b;a=1,b=2,c=3
=== RUN   TestJS/var_a=[];var_b={};var_c=d,e=f
=== RUN   TestJS/var_a=[];var_b={};var_c=d,e=f#01
=== RUN   TestJS/var_a=[];var_b;var_c,e=f
=== RUN   TestJS/var_a=[];f();var_b;f();var_c;f();var_e=f
=== RUN   TestJS/var_{...a}=c;for(var_{...b}=d;b;b++);
=== RUN   TestJS/var_o=8,p=9,x=0,y=1;x=x+2;y=y+3;var_b=1,c=2,d=3
=== RUN   TestJS/var_result=[];for(var_a=0,array=d;a<array.length;a++){var_v=array[a]}
=== RUN   TestJS/function_g(){return}
=== RUN   TestJS/function_g(){return_undefined}
=== RUN   TestJS/function_g(){return_void_0}
=== RUN   TestJS/function_g(){return_a++,void_0}
=== RUN   TestJS/for_(var_a_of_b){continue}
=== RUN   TestJS/for_(var_a_of_b){continue_LABEL}
=== RUN   TestJS/for_(var_a_of_b){break}
=== RUN   TestJS/class_a{static_g(){}}
=== RUN   TestJS/class_a{static_[1](){}}
=== RUN   TestJS/class_a{static*g(){}}
=== RUN   TestJS/class_a{static*[1](){}}
=== RUN   TestJS/class_a{get_g(){}}
=== RUN   TestJS/class_a{get_[1](){}}
=== RUN   TestJS/class_a{set_g(){}}
=== RUN   TestJS/class_a{set_[1](){}}
=== RUN   TestJS/class_a{static_async_g(){}}
=== RUN   TestJS/class_a{static_async_[1](){}}
=== RUN   TestJS/class_a{static_async*g(){}}
=== RUN   TestJS/class_a{static_async*[1](){}}
=== RUN   TestJS/class_a{"f"(){}}
=== RUN   TestJS/class_a{f(){};g(){}}
=== RUN   TestJS/class_a{one;#two_=_2;f(){}}
=== RUN   TestJS/()_=>_{}
=== RUN   TestJS/(a)_=>_{a}
=== RUN   TestJS/(...a)_=>_{}
=== RUN   TestJS/(a=0)_=>_{a}
=== RUN   TestJS/(a,b)_=>_{a,b}
=== RUN   TestJS/a_=>_{a++}
=== RUN   TestJS/x=(a)_=>_{a}
=== RUN   TestJS/x=()_=>_{return}
=== RUN   TestJS/x=(a)_=>_{return_a}
=== RUN   TestJS/x=(a)_=>_{a++;return_a}
=== RUN   TestJS/x=(a)_=>_{while(b);return}
=== RUN   TestJS/x=(a)_=>_{while(b);return_a}
=== RUN   TestJS/x=(a)_=>_{a++}
=== RUN   TestJS/x=(a)_=>_{a++}#01
=== RUN   TestJS/x=(a,b)_=>_a+b
=== RUN   TestJS/async_a_=>_await_b
=== RUN   TestJS/([])=>5
=== RUN   TestJS/({})=>5
=== RUN   TestJS/a=(b+c)+d
=== RUN   TestJS/a=b+(c+d)
=== RUN   TestJS/a=b*(c+d)
=== RUN   TestJS/a=(b*c)+d
=== RUN   TestJS/a=(b.c)++
=== RUN   TestJS/a=(b++).c
=== RUN   TestJS/a=!(b++)
=== RUN   TestJS/a=(b+c)(d)
=== RUN   TestJS/a=b**(c**d)
=== RUN   TestJS/a=(b**c)**d
=== RUN   TestJS/a=false**2
=== RUN   TestJS/a=(++b)**2
=== RUN   TestJS/a=(a||b)&&c
=== RUN   TestJS/a=a||(b&&c)
=== RUN   TestJS/a=(a&&b)||c
=== RUN   TestJS/a=a&&(b||c)
=== RUN   TestJS/a=a&&(b&&c)
=== RUN   TestJS/a=c&&(a??b)
=== RUN   TestJS/a=(a||b)??(c||d)
=== RUN   TestJS/a=(a&&b)??(c&&d)
=== RUN   TestJS/a=(a??b)??(c??d)
=== RUN   TestJS/a=(a||b)||(c||d)
=== RUN   TestJS/a=!(!b)
=== RUN   TestJS/a=(b())
=== RUN   TestJS/a=(b)?.(c,d)
=== RUN   TestJS/a=(b,c)?.(d)
=== RUN   TestJS/a=(b?c:e)?.(d)
=== RUN   TestJS/a=b?c:c
=== RUN   TestJS/a=b?b:c=f
=== RUN   TestJS/a=b||(c=f)
=== RUN   TestJS/a=(-5)**3
=== RUN   TestJS/a=5**(-3)
=== RUN   TestJS/a=(-(+5))**3
=== RUN   TestJS/a=(b,c)+3
=== RUN   TestJS/(a,b)&&c
=== RUN   TestJS/function*x(){a=(yield_b)}
=== RUN   TestJS/function*x(){a=yield_(yield_b)}
=== RUN   TestJS/if((a))while((b));
=== RUN   TestJS/({a}=5)
=== RUN   TestJS/({a:a}=5)
=== RUN   TestJS/({a:"a"}=5)
=== RUN   TestJS/(function(){})
=== RUN   TestJS/(function(){}())
=== RUN   TestJS/(function(){})()
=== RUN   TestJS/(function(){})();x=5;f=6
=== RUN   TestJS/(async_function(){})
=== RUN   TestJS/(class_a{})
=== RUN   TestJS/(let_[a])
=== RUN   TestJS/x=(function(){})
=== RUN   TestJS/x=(function(){}())
=== RUN   TestJS/x=(function(){})()
=== RUN   TestJS/x=(function(){}).a
=== RUN   TestJS/function_g(){await(x+y)}
=== RUN   TestJS/async_function_g(){await(x+y)}
=== RUN   TestJS/function_g(){await(fun()())}
=== RUN   TestJS/async_function_g(){await(fun()())}
=== RUN   TestJS/function_g(){await((fun())())}
=== RUN   TestJS/a=1+"2"+(3+4)
=== RUN   TestJS/(-1)()
=== RUN   TestJS/(-1)(-2)
=== RUN   TestJS/(+new_Date).toString(32)
=== RUN   TestJS/(2).toFixed(0)
=== RUN   TestJS/(0.2).toFixed(0)
=== RUN   TestJS/(2e-8).toFixed(0)
=== RUN   TestJS/(-2).toFixed(0)
=== RUN   TestJS/(a)=>((b)=>c)
=== RUN   TestJS/function_f(a=(3+2)){a}
=== RUN   TestJS/function*a(){yield_a.b}
=== RUN   TestJS/function*a(){(yield_a).b}
=== RUN   TestJS/function*a(){yield_a["-"]}
=== RUN   TestJS/function*a(){(yield_a)["-"]}
=== RUN   TestJS/new(a(b))
=== RUN   TestJS/new(new_a)
=== RUN   TestJS/new_new_a()()
=== RUN   TestJS/new(new_a(b))
=== RUN   TestJS/new(a(b))(c)
=== RUN   TestJS/new(a(b).c)(d)
=== RUN   TestJS/new(a(b)[5])(d)
=== RUN   TestJS/new(a(b)`tmpl`)(d)
=== RUN   TestJS/new(a(b)).c(d)
=== RUN   TestJS/new(a(b))[5](d)
=== RUN   TestJS/new(a(b))`tmpl`(d)
=== RUN   TestJS/new_a().b(c)
=== RUN   TestJS/(new_a).b(c)
=== RUN   TestJS/(new_a.b).c(d)
=== RUN   TestJS/(new_a(b)).c(d)
=== RUN   TestJS/(new_a().b).c(d)
=== RUN   TestJS/new_a()
=== RUN   TestJS/new_a()()
=== RUN   TestJS/new(a.b)instanceof_c
=== RUN   TestJS/new(a[b])instanceof_c
=== RUN   TestJS/new(a`tmpl`)instanceof_c
=== RUN   TestJS/(a()).b(c)
=== RUN   TestJS/(a()[5]).b(c)
=== RUN   TestJS/(a()`tmpl`).b(c)
=== RUN   TestJS/(a?.b).c(d)
=== RUN   TestJS/(a?.(c)).d(e)
=== RUN   TestJS/class_a_extends_(new_b){}
=== RUN   TestJS/(new.target)
=== RUN   TestJS/(import.meta)
=== RUN   TestJS/(`tmpl`)
=== RUN   TestJS/(a`tmpl`)
=== RUN   TestJS/a=-(b=5)
=== RUN   TestJS/f({},(a=5,b))
=== RUN   TestJS/for(var_a=(b_in_c);;);
=== RUN   TestJS/(1,2,a=3)&&b
=== RUN   TestJS/(1,2,a||3)&&b
=== RUN   TestJS/(1,2,a??3)&&b
=== RUN   TestJS/(1,2,a&&3)&&b
=== RUN   TestJS/(1,2,a|3)&&b
=== RUN   TestJS/(a,b)?c:b
=== RUN   TestJS/(a,b)?c:d
=== RUN   TestJS/f(...a,...b)
=== RUN   TestJS/a?true:false
=== RUN   TestJS/a==b?true:false
=== RUN   TestJS/!a?true:false
=== RUN   TestJS/a?false:true
=== RUN   TestJS/!a?false:true
=== RUN   TestJS/a?!0:!1
=== RUN   TestJS/a?0:1
=== RUN   TestJS/!!a?0:1
=== RUN   TestJS/a&&b?!1:!0
=== RUN   TestJS/a&&b?!0:!1
=== RUN   TestJS/a?true:5
=== RUN   TestJS/a?5:false
=== RUN   TestJS/!a?true:5
=== RUN   TestJS/!a?5:false
=== RUN   TestJS/a==b?true:5
=== RUN   TestJS/a!=b?true:5
=== RUN   TestJS/a==b?false:5
=== RUN   TestJS/a!=b?false:5
=== RUN   TestJS/a===b?false:5
=== RUN   TestJS/a!==b?false:5
=== RUN   TestJS/a==b?5:true
=== RUN   TestJS/a==b?5:false
=== RUN   TestJS/a<b?5:true
=== RUN   TestJS/!(a<b)?5:true
=== RUN   TestJS/!true?5:true
=== RUN   TestJS/true?a:b
=== RUN   TestJS/false?a:b
=== RUN   TestJS/!false?a:b
=== RUN   TestJS/!!false?a:b
=== RUN   TestJS/!!!false?a:b
=== RUN   TestJS/undefined?a:b
=== RUN   TestJS/NaN?a:b
=== RUN   TestJS/1?a:b
=== RUN   TestJS/0.00e100?a:b
=== RUN   TestJS/0x00?a:b
=== RUN   TestJS/0B00?a:b
=== RUN   TestJS/0o00?a:b
=== RUN   TestJS/0n?a:b
=== RUN   TestJS/!0
=== RUN   TestJS/!42
=== RUN   TestJS/!"str"
=== RUN   TestJS/!/regexp/
=== RUN   TestJS/typeof_a==='object'
=== RUN   TestJS/typeof_a!=='object'
=== RUN   TestJS/'object'===typeof_a
=== RUN   TestJS/'object'!==typeof_a
=== RUN   TestJS/typeof_a===b
=== RUN   TestJS/a!=null?a:b
=== RUN   TestJS/a==null?b:a
=== RUN   TestJS/a!=undefined?a:b
=== RUN   TestJS/a==undefined?b:a
=== RUN   TestJS/a==null?true:a
=== RUN   TestJS/null==a?true:a
=== RUN   TestJS/a!=null?a:true
=== RUN   TestJS/a==undefined?true:a
=== RUN   TestJS/a!=undefined?a:true
=== RUN   TestJS/a?a:b
=== RUN   TestJS/a?b:a
=== RUN   TestJS/a&&=b
=== RUN   TestJS/a||=b
=== RUN   TestJS/a??=b
=== RUN   TestJS/a==false
=== RUN   TestJS/a===false
=== RUN   TestJS/!(a||b)
=== RUN   TestJS/!(a&&b)
=== RUN   TestJS/!(a&&b)&&c
=== RUN   TestJS/c&&!(a&&b===5)
=== RUN   TestJS/c&&!(!a&&b!==5)
=== RUN   TestJS/c&&!(a==3&&b!==5)
=== RUN   TestJS/!(a>=0&&a<=1||a>=2&&a<=3)
=== RUN   TestJS/a===false||b===true?false:true
=== RUN   TestJS/async_function_g(){await_x+y}
=== RUN   TestJS/a={"property":_val1,_"2":_val2,_"3name":_val3};
=== RUN   TestJS/()_=>_{_const_v=6;_x={v}_}
=== RUN   TestJS/a=obj["if"]
=== RUN   TestJS/a=obj["2"]
=== RUN   TestJS/a=obj["3name"]
=== RUN   TestJS/a=b`tmpl${a?b:b}tmpl`
=== RUN   TestJS/a=b?.[c]
=== RUN   TestJS/a=b.#c
=== RUN   TestJS/a=b().#c
=== RUN   TestJS/a=b?.#c
=== RUN   TestJS/a={b(c){c}}
=== RUN   TestJS/a(b,...c)
=== RUN   TestJS/let_a="string";a
=== RUN   TestJS/f((a,b)||d)
=== RUN   TestJS/b=5;return_a+b
=== RUN   TestJS/b=5;throw_a+b
=== RUN   TestJS/a();b();return_c()
=== RUN   TestJS/a();b();throw_c()
=== RUN   TestJS/a=b;if(a){return_a}else_return_b
=== RUN   TestJS/a=5;if(b)while(c);
=== RUN   TestJS/a=5;while(b)c()
=== RUN   TestJS/a=5;while(b){c()}
=== RUN   TestJS/a=5;for(;b;)c()
=== RUN   TestJS/a=5;for(b=4;b;)c()
=== RUN   TestJS/a_in_5;for(b=4;b;)c()
=== RUN   TestJS/var_a=5;for(;a;)c()
=== RUN   TestJS/let_a=5;for(;a;)c()
=== RUN   TestJS/var_a=b_in_c;for(;a;)c()
=== RUN   TestJS/var_a=5;for(var_a=6,b;b;)c()
=== RUN   TestJS/var_a=5;for(var_a,b;b;)c()
=== RUN   TestJS/var_a=5;while(a)c()
=== RUN   TestJS/var_a=5;while(a){c()}
=== RUN   TestJS/let_a=5;while(a)c()
=== RUN   TestJS/a=5;for(var_b=4;b;)c()
=== RUN   TestJS/a=5;switch(b=4){}
=== RUN   TestJS/a=5;with(b=4){}
=== RUN   TestJS/(function(){})();(function(){})()
=== RUN   TestJS//\\\/\[/
=== RUN   TestJS//[\\\]]/
=== RUN   TestJS//[\[]/
=== RUN   TestJS//\.\cA\x10\u0010\p{x}\P{x}\0\f\v\n\r\t\S\s\W\w\D\d\b\B\k/
=== RUN   TestJS//\^\|\(\)\1\*\+\?\{\$/
=== RUN   TestJS//[^\-]/
=== RUN   TestJS//[^\-\-]/
=== RUN   TestJS//[\^\-\-]/
=== RUN   TestJS//[^\-\-\-]/
=== RUN   TestJS//[^a-b\-]/
=== RUN   TestJS//[^a-b\-\-]/
=== RUN   TestJS//[^a-b\-\-\-]/
=== RUN   TestJS//[^a\-\--\-\-\-]/
=== RUN   TestJS/let_o=null;try{o=(o?.a).b||"FAIL"}catch(x){}console.log(o||"PASS")
=== RUN   TestJS/1..a
=== RUN   TestJS/1.5.a
=== RUN   TestJS/1e4.a
=== RUN   TestJS/t0.a
=== RUN   TestJS/for(;a_<_!--script;);
=== RUN   TestJS/for(;a_<_/script>/;);
=== RUN   TestJS/a<<!--script
=== RUN   TestJS/a<</script>/
=== RUN   TestJS/function_f(a,b){a();for(const_c_of_b){const_b=0}}
=== RUN   TestJS/return_a,b,void_0
=== RUN   TestJS/var_arr=[];var_slice=arr.slice;var_concat=arr.concat;var_push=arr.push;var_indexOf=arr.indexOf;var_class2type={};
=== RUN   TestJS/var_arr=[];var_class2type={};a=5;var_rlocalProtocol=0
=== RUN   TestJS/a=b;if(!o)return_c;return_d
=== RUN   TestJS/({"":a})
=== RUN   TestJS/a[""]
=== RUN   TestJS/function_f(){;}
=== RUN   TestJS/0xeb00000000
=== RUN   TestJS/export{a,}
=== RUN   TestJS/var_D;var{U,W,W}=y
=== RUN   TestJS/var_A;var_b=(function(){var_e;})=c,d
=== RUN   TestJS/var_a=/\s?auto?\s?/i_var_b;a,b
=== RUN   TestJS/false`string`
=== RUN   TestJS/x_/_/\d+/.exec(s)[0]
=== RUN   TestJS/()=>{return{a}}
=== RUN   TestJS/()=>({a})
=== RUN   TestJS/function_f(){if(a){return_1}else_if(b){return_2}return_3}
=== RUN   TestJS/new_RegExp('\xAA\xB5')
=== RUN   TestJS/for(var_a;;)a();var_b=5
=== RUN   TestJS/if(e?0:n=1,o=2){o.a}
=== RUN   TestJS/const_a=(a,b)=>({...a,b})
=== RUN   TestJS/if(!a)debugger;
=== RUN   TestJS/export_function_a(b){b}
=== RUN   TestJS/switch(a){case_0:b=c;d=e}
=== RUN   TestJS/if(a){const_b=0}
=== RUN   TestJS/()=>({a(){b=!b}})
=== RUN   TestJS/var_a=1;function_f(){return_1}var{min,max}=Math;function_g(){return_2}
=== RUN   TestJS/const_f=x=>void_console.log(x)
=== RUN   TestJS/(function(){var_a=b;var_c=d.x,e=f.y})()
=== RUN   TestJS/var_a=1;g();a=2;let_b=3
--- PASS: TestJS (0.01s)
    --- PASS: TestJS/#!shebang (0.00s)
    --- PASS: TestJS//*comment*/a (0.00s)
    --- PASS: TestJS//*!comment*/a (0.00s)
    --- PASS: TestJS///!comment1__//!comment2_a (0.00s)
    --- PASS: TestJS/debugger (0.00s)
    --- PASS: TestJS/"use_strict" (0.00s)
    --- PASS: TestJS/1.0 (0.00s)
    --- PASS: TestJS/1000 (0.00s)
    --- PASS: TestJS/1e10 (0.00s)
    --- PASS: TestJS/1e-10 (0.00s)
    --- PASS: TestJS/0b1001 (0.00s)
    --- PASS: TestJS/0o11 (0.00s)
    --- PASS: TestJS/0x0D (0.00s)
    --- PASS: TestJS/0x0d (0.00s)
    --- PASS: TestJS/+_+x (0.00s)
    --- PASS: TestJS/-_-x (0.00s)
    --- PASS: TestJS/-_+x (0.00s)
    --- PASS: TestJS/+_++x (0.00s)
    --- PASS: TestJS/-_--x (0.00s)
    --- PASS: TestJS/-_++x (0.00s)
    --- PASS: TestJS/a_+_++b (0.00s)
    --- PASS: TestJS/a_-_--b (0.00s)
    --- PASS: TestJS/a++_+b (0.00s)
    --- PASS: TestJS/a--_-b (0.00s)
    --- PASS: TestJS/a_-_++b (0.00s)
    --- PASS: TestJS/a--_>_b (0.00s)
    --- PASS: TestJS/(a--)_>_b (0.00s)
    --- PASS: TestJS/a--_<_b (0.00s)
    --- PASS: TestJS/a_<_!--b (0.00s)
    --- PASS: TestJS/a_>_!--b (0.00s)
    --- PASS: TestJS/!--b (0.00s)
    --- PASS: TestJS//a/_+_b (0.00s)
    --- PASS: TestJS//a/_instanceof_b (0.00s)
    --- PASS: TestJS/[a]_instanceof_b (0.00s)
    --- PASS: TestJS/let_a_=_5;a (0.00s)
    --- PASS: TestJS/let_a_=_5,b;a,b (0.00s)
    --- PASS: TestJS/let_a,b_=_5;a,b (0.00s)
    --- PASS: TestJS/function_a(){} (0.00s)
    --- PASS: TestJS/function_a(b){b} (0.00s)
    --- PASS: TestJS/function_a(b,_c,_...d){} (0.00s)
    --- PASS: TestJS/function_*_a(){} (0.00s)
    --- PASS: TestJS/function_a(){};_return_5 (0.00s)
    --- PASS: TestJS/x_=_function_(){} (0.00s)
    --- PASS: TestJS/x_=_function_a(){} (0.00s)
    --- PASS: TestJS/x_=_function_(a){a} (0.00s)
    --- PASS: TestJS/x_=_function_(a,_b,_...c){} (0.00s)
    --- PASS: TestJS/x_=_function_(){};y=z (0.00s)
    --- PASS: TestJS/return_5 (0.00s)
    --- PASS: TestJS/return_.5 (0.00s)
    --- PASS: TestJS/return-5 (0.00s)
    --- PASS: TestJS/break_a (0.00s)
    --- PASS: TestJS/continue_a (0.00s)
    --- PASS: TestJS/label:_b (0.00s)
    --- PASS: TestJS/typeof_a (0.00s)
    --- PASS: TestJS/new_RegExp() (0.00s)
    --- PASS: TestJS/switch_(a)_{_case_b:_5;_default:_6} (0.00s)
    --- PASS: TestJS/switch_(a)_{_case_b:_{var_c;return_c};_default:_6} (0.00s)
    --- PASS: TestJS/switch_(a)_{_case_b:_5_}while(b); (0.00s)
    --- PASS: TestJS/switch_(a)_{_case_"text":_5} (0.00s)
    --- PASS: TestJS/let_a=5;switch(b){case_0:let_a=5} (0.00s)
    --- PASS: TestJS/with_(a_=_b)_x (0.00s)
    --- PASS: TestJS/with_(a_=_b)_{x} (0.00s)
    --- PASS: TestJS/import_'path' (0.00s)
    --- PASS: TestJS/import_x_from_'path' (0.00s)
    --- PASS: TestJS/import_*_as_b_from_'path' (0.00s)
    --- PASS: TestJS/import_{a_as_b}_from_'path' (0.00s)
    --- PASS: TestJS/import_{a_as_b,_c}_from_'path' (0.00s)
    --- PASS: TestJS/import_x,_*_as_b_from_'path' (0.00s)
    --- PASS: TestJS/import_x,_{a_as_b,_c}_from_'path' (0.00s)
    --- PASS: TestJS/export_*_from_'path' (0.00s)
    --- PASS: TestJS/export_*_as_ns_from_'path' (0.00s)
    --- PASS: TestJS/export_{a_as_b}_from_'path' (0.00s)
    --- PASS: TestJS/export_{a_as_b,_c}_from_'path' (0.00s)
    --- PASS: TestJS/export_{a_as_b,_c} (0.00s)
    --- PASS: TestJS/export_var_a_=_b (0.00s)
    --- PASS: TestJS/export_function_a(){} (0.00s)
    --- PASS: TestJS/export_default_a_=_b (0.00s)
    --- PASS: TestJS/export_default_a_=_b;c=d (0.00s)
    --- PASS: TestJS/export_default_function_a(){};c=d (0.00s)
    --- PASS: TestJS/!class_{} (0.00s)
    --- PASS: TestJS/class_a_{} (0.00s)
    --- PASS: TestJS/class_a_extends_b_{} (0.00s)
    --- PASS: TestJS/class_a_extends(!b){} (0.00s)
    --- PASS: TestJS/class_a_{_f(a)_{a}_} (0.00s)
    --- PASS: TestJS/class_a_{_f(a)_{a};_static_g(b)_{b}_} (0.00s)
    --- PASS: TestJS/for_(var_a_=_5;_a_<_10;_a++){a} (0.00s)
    --- PASS: TestJS/for_(a,b_=_5;_a_<_10;_a++){a} (0.00s)
    --- PASS: TestJS/async_function_f(){for_await_(var_a_of_b){a}} (0.00s)
    --- PASS: TestJS/for_(var_a_in_b){a} (0.00s)
    --- PASS: TestJS/for_(a_in_b){a} (0.00s)
    --- PASS: TestJS/for_(var_a_of_b){a} (0.00s)
    --- PASS: TestJS/for_(a_of_b){a} (0.00s)
    --- PASS: TestJS/for_(;;){let_a;a} (0.00s)
    --- PASS: TestJS/var_a;for(var_b;;){let_a;a++}a,b (0.00s)
    --- PASS: TestJS/var_a;for(var_b;;){let_c_=_10;c++}a,b (0.00s)
    --- PASS: TestJS/while(a_<_10){a} (0.00s)
    --- PASS: TestJS/while(a_<_10){a;b} (0.00s)
    --- PASS: TestJS/while(a_<_10){while(b);c} (0.00s)
    --- PASS: TestJS/do_{a}_while(a_<_10) (0.00s)
    --- PASS: TestJS/do_[a]=5;_while(a_<_10) (0.00s)
    --- PASS: TestJS/do_[a]=5;_while(a_<_10);return_a (0.00s)
    --- PASS: TestJS/throw_a (0.00s)
    --- PASS: TestJS/throw_[a] (0.00s)
    --- PASS: TestJS/try_{a}_catch_{b} (0.00s)
    --- PASS: TestJS/try_{a}_catch(e)_{b} (0.00s)
    --- PASS: TestJS/try_{a}_catch(e)_{b}_finally_{c} (0.00s)
    --- PASS: TestJS/try_{a}_finally_{c} (0.00s)
    --- PASS: TestJS/a=b;c=d (0.00s)
    --- PASS: TestJS/0,"" (0.00s)
    --- PASS: TestJS/0,"\x7" (0.00s)
    --- PASS: TestJS/0,"string\'string" (0.00s)
    --- PASS: TestJS/0,'string\"string' (0.00s)
    --- PASS: TestJS/0,'string\t\f\v\bstring' (0.00s)
    --- PASS: TestJS/0,"string\a\c\'string" (0.00s)
    --- PASS: TestJS/0,"string\∀string" (0.00s)
    --- PASS: TestJS/0,"string\0\uFFFFstring" (0.00s)
    --- PASS: TestJS/0,"string\x00\x55\x0A\x0D\x22\x27string" (0.00s)
    --- PASS: TestJS/0,"string\000\12\015\042\47\411string" (0.00s)
    --- PASS: TestJS/0,'string\n\rstring' (0.00s)
    --- PASS: TestJS/0,'string\__string\_string\_string\_string\_string' (0.00s)
    --- PASS: TestJS/0,"str1ng"_+_"str2ng" (0.00s)
    --- PASS: TestJS/0,"str1ng"_+_"str2ng"_+_"str3ng" (0.00s)
    --- PASS: TestJS/0,"padding"_+_this (0.00s)
    --- PASS: TestJS/0,"<\/script>" (0.00s)
    --- PASS: TestJS/0,"</scr"+"ipt>" (0.00s)
    --- PASS: TestJS/0,"\"" (0.00s)
    --- PASS: TestJS/0,'\'""' (0.00s)
    --- PASS: TestJS/0,"\"\"a'" (0.00s)
    --- PASS: TestJS/0,"'"_+_'"' (0.00s)
    --- PASS: TestJS/0,'"'_+_"'" (0.00s)
    --- PASS: TestJS/x=true (0.00s)
    --- PASS: TestJS/x=false (0.00s)
    --- PASS: TestJS/x=false() (0.00s)
    --- PASS: TestJS/false (0.00s)
    --- PASS: TestJS/x=undefined (0.00s)
    --- PASS: TestJS/x=undefined() (0.00s)
    --- PASS: TestJS/x=undefined.a (0.00s)
    --- PASS: TestJS/x=Infinity (0.00s)
    --- PASS: TestJS/x=Infinity() (0.00s)
    --- PASS: TestJS/x=2**Infinity (0.00s)
    --- PASS: TestJS/class_a_extends_undefined_{} (0.00s)
    --- PASS: TestJS/new_true (0.00s)
    --- PASS: TestJS/function*a(){yield_undefined} (0.00s)
    --- PASS: TestJS/function*a(){yield*undefined} (0.00s)
    --- PASS: TestJS/if(a){return_b} (0.00s)
    --- PASS: TestJS/if(a){b_=_5;return_b} (0.00s)
    --- PASS: TestJS/if(a) (0.00s)
    --- PASS: TestJS/if(a){} (0.00s)
    --- PASS: TestJS/if(a)_a (0.00s)
    --- PASS: TestJS/if(a)_b (0.00s)
    --- PASS: TestJS/if(a,b)_c (0.00s)
    --- PASS: TestJS/if(a){}else; (0.00s)
    --- PASS: TestJS/if(a){}else{} (0.00s)
    --- PASS: TestJS/if(a){}else{;} (0.00s)
    --- PASS: TestJS/if(a){}else{b} (0.00s)
    --- PASS: TestJS/if(a)a;else_b (0.00s)
    --- PASS: TestJS/if(a)b;else_b (0.00s)
    --- PASS: TestJS/if(a){b=c}else_if(d){e=f} (0.00s)
    --- PASS: TestJS/if(a){b=c;y=z}else_if(d){e=f} (0.00s)
    --- PASS: TestJS/if(a)while(b){c;d}else_e (0.00s)
    --- PASS: TestJS/if(a)while(b){c}else_e (0.00s)
    --- PASS: TestJS/if(a){_if(b)_c_} (0.00s)
    --- PASS: TestJS/if(a){_if(b)_c_}_else_e (0.00s)
    --- PASS: TestJS/if(a){_if(b)_c;_else_d}_else_e (0.00s)
    --- PASS: TestJS/if(a){_if(b)_c;_else_for(x;y;z){f=g}}_else_e (0.00s)
    --- PASS: TestJS/if(a){_if(b)_c;_else_{for(x;y;z){f=g}}}_else_e (0.00s)
    --- PASS: TestJS/if(a)a={b};else_e (0.00s)
    --- PASS: TestJS/if(a)_a;_else_[e]=4 (0.00s)
    --- PASS: TestJS/if(a){_a_=_b?c:function(d){d}_}_else_e (0.00s)
    --- PASS: TestJS/if(a)while(b){if(c)d;_else_e}else_f (0.00s)
    --- PASS: TestJS/if(a)b=c (0.00s)
    --- PASS: TestJS/if(!a)b=c (0.00s)
    --- PASS: TestJS/if(a||d)b=c (0.00s)
    --- PASS: TestJS/if(a);else_b=c (0.00s)
    --- PASS: TestJS/if(!a);else_b=c (0.00s)
    --- PASS: TestJS/if(a)b=c;else_e (0.00s)
    --- PASS: TestJS/if(a)b=c,f;else_e (0.00s)
    --- PASS: TestJS/if(a){b=c}else{if(d){e=f}else{g=h}} (0.00s)
    --- PASS: TestJS/if(a){b=c}else_if(d){e=f}else_if(g){h=i} (0.00s)
    --- PASS: TestJS/if(a){if(b)c;else_d}else{e} (0.00s)
    --- PASS: TestJS/if(a){if(b)c;else_d}else{d} (0.00s)
    --- PASS: TestJS/if(a){if(b)c;else_false}else{d} (0.00s)
    --- PASS: TestJS/if(a){if(b)c;else_d}else{false} (0.00s)
    --- PASS: TestJS/if(a){if(b)c;else_false}else{false} (0.00s)
    --- PASS: TestJS/if(a)return_a;else_return_b (0.00s)
    --- PASS: TestJS/if(a)return_a;else_a++ (0.00s)
    --- PASS: TestJS/if(a)return_b;else_a++ (0.00s)
    --- PASS: TestJS/if(a)throw_b;else_a++ (0.00s)
    --- PASS: TestJS/if(a)break;else_a++ (0.00s)
    --- PASS: TestJS/if(a)return;else_return (0.00s)
    --- PASS: TestJS/if(a)throw_a;else_throw_b (0.00s)
    --- PASS: TestJS/if(a)return_a;else_a=b (0.00s)
    --- PASS: TestJS/if(a){a++;return_a}else_a=b (0.00s)
    --- PASS: TestJS/if(a){a++;return_a}else_if(b)a=b (0.00s)
    --- PASS: TestJS/if(a){a++;return}else_a=b (0.00s)
    --- PASS: TestJS/if(a){return}else_{a=b;while(c){}} (0.00s)
    --- PASS: TestJS/if(a){a++;return_a}else_return (0.00s)
    --- PASS: TestJS/if(a){a++;return_a}return (0.00s)
    --- PASS: TestJS/if(a){return_a}return_b (0.00s)
    --- PASS: TestJS/if(a);else_return_a;return_b (0.00s)
    --- PASS: TestJS/if(a){return_a}b=c;return_b (0.00s)
    --- PASS: TestJS/if(a){return}b=c;return_b (0.00s)
    --- PASS: TestJS/if(a){return_a}b=c;return (0.00s)
    --- PASS: TestJS/if(a){return}return (0.00s)
    --- PASS: TestJS/if(a);else{return}return (0.00s)
    --- PASS: TestJS/if(a){throw_a}b=c;throw_b (0.00s)
    --- PASS: TestJS/if(a);else{throw_a}b=c;throw_b (0.00s)
    --- PASS: TestJS/if(a)a++;else_b;if(b)b++;else_c (0.00s)
    --- PASS: TestJS/if(a){while(b);} (0.00s)
    --- PASS: TestJS/if(a){while(b);c} (0.00s)
    --- PASS: TestJS/if(a){if(b){while(c);}} (0.00s)
    --- PASS: TestJS/if(a){}else{while(b);} (0.00s)
    --- PASS: TestJS/if(a){return_b}else{while(c);} (0.00s)
    --- PASS: TestJS/if(a){return_b}else{while(c);d} (0.00s)
    --- PASS: TestJS/if(!a){while(b);c} (0.00s)
    --- PASS: TestJS/while(a){if(b)continue;if(c)continue;else_d} (0.00s)
    --- PASS: TestJS/while(a)if(b)continue;else_c (0.00s)
    --- PASS: TestJS/while(a)if(b)return_c;else_return_d (0.00s)
    --- PASS: TestJS/while(a){if(b)continue;else_c} (0.00s)
    --- PASS: TestJS/if(a){while(b)if(c)5}else{6} (0.00s)
    --- PASS: TestJS/if(a){for(;;)if(b)break}else_c (0.00s)
    --- PASS: TestJS/if(a){for(d_in_e)if(b)break}else_c (0.00s)
    --- PASS: TestJS/if(a){for(d_of_e)if(b)break}else_c (0.00s)
    --- PASS: TestJS/if(a){for(d_of_e)if(f)g()}else_c (0.00s)
    --- PASS: TestJS/if(a){d:if(b)break}else_c (0.00s)
    --- PASS: TestJS/if(a){with(d)if(b)break}else_c (0.00s)
    --- PASS: TestJS/if(a)return_b;if(c)return_d;return_e (0.00s)
    --- PASS: TestJS/if(a,b)b (0.00s)
    --- PASS: TestJS/if(a,b)b;else_d (0.00s)
    --- PASS: TestJS/if(a=b)a;else_b (0.00s)
    --- PASS: TestJS/if(!a&&!b){return_true}else_if(!a||!b){return_false}return_c&&d (0.00s)
    --- PASS: TestJS/if(!a){if(b){throw_c}else{return_c}}else{return_a} (0.00s)
    --- PASS: TestJS/if(!a){return_y}else_if(b){if(c){return_x}}return_z (0.00s)
    --- PASS: TestJS/var_a;var_b;a,b (0.00s)
    --- PASS: TestJS/const_a=1;const_b=2;a,b (0.00s)
    --- PASS: TestJS/let_a=1;let_b=2;a,b (0.00s)
    --- PASS: TestJS/var_a;if(a)var_b;else_b (0.00s)
    --- PASS: TestJS/var_a;if(a)var_b=5;b (0.00s)
    --- PASS: TestJS/var_a;for(var_b=0;b;b++);a (0.00s)
    --- PASS: TestJS/var_a=1;for(var_b=0;b;b++);a (0.00s)
    --- PASS: TestJS/var_a=1;for(var_a;a;a++); (0.00s)
    --- PASS: TestJS/var_a;for(var_a=1;a;a++); (0.00s)
    --- PASS: TestJS/var_[,,a,,]=b (0.00s)
    --- PASS: TestJS/var_[,,a,,...c]=b (0.00s)
    --- PASS: TestJS/const_a=3;for(const_b=0;b;b++);a (0.00s)
    --- PASS: TestJS/var_a;for(let_b=0;b;b++);a (0.00s)
    --- PASS: TestJS/var_[a,]=[b,] (0.00s)
    --- PASS: TestJS/var_[a,b=5,...c]=[d,e,...f] (0.00s)
    --- PASS: TestJS/var_[a,,]=[b,,] (0.00s)
    --- PASS: TestJS/var_{a,}=b (0.00s)
    --- PASS: TestJS/var_{a:a}=b (0.00s)
    --- PASS: TestJS/var_{a,b=5,...c}={d,e=7,...f} (0.00s)
    --- PASS: TestJS/var_{[a+b]:_c}=d (0.00s)
    --- PASS: TestJS/for(var_[a]_in_b); (0.00s)
    --- PASS: TestJS/for(var_{a}_of_b); (0.00s)
    --- PASS: TestJS/for(var_a_in_b);var_c (0.00s)
    --- PASS: TestJS/for(var_a_in_b);var_c=6,d=7 (0.00s)
    --- PASS: TestJS/for(var_a=5,c=6;;); (0.00s)
    --- PASS: TestJS/while(a);var_b;var_c (0.00s)
    --- PASS: TestJS/while(a){d()}var_b;var_c (0.00s)
    --- PASS: TestJS/function_a(){}var_a (0.00s)
    --- PASS: TestJS/var_a;function_a(){} (0.00s)
    --- PASS: TestJS/var_[a,b=5,,...c]=[d,e,...f];var_z;z (0.00s)
    --- PASS: TestJS/var_{a,b=5,[5+8]:c,...d}={d,e,...f};var_z;z (0.00s)
    --- PASS: TestJS/var_a=5;var_b=6;a,b (0.00s)
    --- PASS: TestJS/var_a;var_b=6;a=7;b (0.00s)
    --- PASS: TestJS/var_a=5;var_b=6;a=7,b (0.00s)
    --- PASS: TestJS/var_a;var_b=6;a,b,z=7 (0.00s)
    --- PASS: TestJS/for(var_a=6,b=7;;);var_c=8;a,b,c (0.00s)
    --- PASS: TestJS/for(var_c;b;){let_a=8;a};var_a;a (0.00s)
    --- PASS: TestJS/for(;b;){let_a=8;a};var_a;var_b;a (0.00s)
    --- PASS: TestJS/var_a=1,b=2;while(c);var_d=3,e=4;a,b,d,e (0.00s)
    --- PASS: TestJS/var_z;var_[a,b=5,,...c]=[d,e,...f];z (0.00s)
    --- PASS: TestJS/var_z;var_{a,b=5,[5+8]:c,...d}={d,e,...f};z (0.00s)
    --- PASS: TestJS/var_z;z;var_[a,b=5,,...c]=[d,e,...f];a (0.00s)
    --- PASS: TestJS/var_{a,b=5,[5+8]:c,d:e,...f}=z;f (0.00s)
    --- PASS: TestJS/var_a;var_{}=b; (0.00s)
    --- PASS: TestJS/"use_strict";var_a;var_b;b=5 (0.00s)
    --- PASS: TestJS/"use_strict";z+=6;var_a;var_b;b=5 (0.00s)
    --- PASS: TestJS/!function(){"use_strict";return_a} (0.00s)
    --- PASS: TestJS/var_a;var{b}=c; (0.00s)
    --- PASS: TestJS/var_a;var[b]=c; (0.00s)
    --- PASS: TestJS/var_a;f();var_b=c; (0.00s)
    --- PASS: TestJS/var{a}=x;f();var{b}=c; (0.00s)
    --- PASS: TestJS/var{a}=x;f();var_d,{b}=c; (0.00s)
    --- PASS: TestJS/var{a}=x;f();var[b]=c; (0.00s)
    --- PASS: TestJS/var{a}=x;f();var[b,d]=c; (0.00s)
    --- PASS: TestJS/var{a}=x;f();var[bd]=c; (0.00s)
    --- PASS: TestJS/var{a}=x;f();var_bc=e; (0.00s)
    --- PASS: TestJS/var{a}=x;f();var_bcd=e; (0.00s)
    --- PASS: TestJS/var{a}=x;f();var_b,d; (0.00s)
    --- PASS: TestJS/var{a}=x;f();var_b,d=e; (0.00s)
    --- PASS: TestJS/var{a}=x;f();var_b=c,d=e; (0.00s)
    --- PASS: TestJS/var{a}=x;f();var[b]=c,d=e; (0.00s)
    --- PASS: TestJS/var_a=0;a=1 (0.00s)
    --- PASS: TestJS/var_a,b;a=b (0.00s)
    --- PASS: TestJS/var_a,b=c;a=b (0.00s)
    --- PASS: TestJS/var_a,b=c;b=a (0.00s)
    --- PASS: TestJS/var{a}=f;var_b=c,d=e; (0.00s)
    --- PASS: TestJS/var_a,b;a=1,b=2,c=3 (0.00s)
    --- PASS: TestJS/var_a=[];var_b={};var_c=d,e=f (0.00s)
    --- PASS: TestJS/var_a=[];var_b={};var_c=d,e=f#01 (0.00s)
    --- PASS: TestJS/var_a=[];var_b;var_c,e=f (0.00s)
    --- PASS: TestJS/var_a=[];f();var_b;f();var_c;f();var_e=f (0.00s)
    --- PASS: TestJS/var_{...a}=c;for(var_{...b}=d;b;b++); (0.00s)
    --- PASS: TestJS/var_o=8,p=9,x=0,y=1;x=x+2;y=y+3;var_b=1,c=2,d=3 (0.00s)
    --- PASS: TestJS/var_result=[];for(var_a=0,array=d;a<array.length;a++){var_v=array[a]} (0.00s)
    --- PASS: TestJS/function_g(){return} (0.00s)
    --- PASS: TestJS/function_g(){return_undefined} (0.00s)
    --- PASS: TestJS/function_g(){return_void_0} (0.00s)
    --- PASS: TestJS/function_g(){return_a++,void_0} (0.00s)
    --- PASS: TestJS/for_(var_a_of_b){continue} (0.00s)
    --- PASS: TestJS/for_(var_a_of_b){continue_LABEL} (0.00s)
    --- PASS: TestJS/for_(var_a_of_b){break} (0.00s)
    --- PASS: TestJS/class_a{static_g(){}} (0.00s)
    --- PASS: TestJS/class_a{static_[1](){}} (0.00s)
    --- PASS: TestJS/class_a{static*g(){}} (0.00s)
    --- PASS: TestJS/class_a{static*[1](){}} (0.00s)
    --- PASS: TestJS/class_a{get_g(){}} (0.00s)
    --- PASS: TestJS/class_a{get_[1](){}} (0.00s)
    --- PASS: TestJS/class_a{set_g(){}} (0.00s)
    --- PASS: TestJS/class_a{set_[1](){}} (0.00s)
    --- PASS: TestJS/class_a{static_async_g(){}} (0.00s)
    --- PASS: TestJS/class_a{static_async_[1](){}} (0.00s)
    --- PASS: TestJS/class_a{static_async*g(){}} (0.00s)
    --- PASS: TestJS/class_a{static_async*[1](){}} (0.00s)
    --- PASS: TestJS/class_a{"f"(){}} (0.00s)
    --- PASS: TestJS/class_a{f(){};g(){}} (0.00s)
    --- PASS: TestJS/class_a{one;#two_=_2;f(){}} (0.00s)
    --- PASS: TestJS/()_=>_{} (0.00s)
    --- PASS: TestJS/(a)_=>_{a} (0.00s)
    --- PASS: TestJS/(...a)_=>_{} (0.00s)
    --- PASS: TestJS/(a=0)_=>_{a} (0.00s)
    --- PASS: TestJS/(a,b)_=>_{a,b} (0.00s)
    --- PASS: TestJS/a_=>_{a++} (0.00s)
    --- PASS: TestJS/x=(a)_=>_{a} (0.00s)
    --- PASS: TestJS/x=()_=>_{return} (0.00s)
    --- PASS: TestJS/x=(a)_=>_{return_a} (0.00s)
    --- PASS: TestJS/x=(a)_=>_{a++;return_a} (0.00s)
    --- PASS: TestJS/x=(a)_=>_{while(b);return} (0.00s)
    --- PASS: TestJS/x=(a)_=>_{while(b);return_a} (0.00s)
    --- PASS: TestJS/x=(a)_=>_{a++} (0.00s)
    --- PASS: TestJS/x=(a)_=>_{a++}#01 (0.00s)
    --- PASS: TestJS/x=(a,b)_=>_a+b (0.00s)
    --- PASS: TestJS/async_a_=>_await_b (0.00s)
    --- PASS: TestJS/([])=>5 (0.00s)
    --- PASS: TestJS/({})=>5 (0.00s)
    --- PASS: TestJS/a=(b+c)+d (0.00s)
    --- PASS: TestJS/a=b+(c+d) (0.00s)
    --- PASS: TestJS/a=b*(c+d) (0.00s)
    --- PASS: TestJS/a=(b*c)+d (0.00s)
    --- PASS: TestJS/a=(b.c)++ (0.00s)
    --- PASS: TestJS/a=(b++).c (0.00s)
    --- PASS: TestJS/a=!(b++) (0.00s)
    --- PASS: TestJS/a=(b+c)(d) (0.00s)
    --- PASS: TestJS/a=b**(c**d) (0.00s)
    --- PASS: TestJS/a=(b**c)**d (0.00s)
    --- PASS: TestJS/a=false**2 (0.00s)
    --- PASS: TestJS/a=(++b)**2 (0.00s)
    --- PASS: TestJS/a=(a||b)&&c (0.00s)
    --- PASS: TestJS/a=a||(b&&c) (0.00s)
    --- PASS: TestJS/a=(a&&b)||c (0.00s)
    --- PASS: TestJS/a=a&&(b||c) (0.00s)
    --- PASS: TestJS/a=a&&(b&&c) (0.00s)
    --- PASS: TestJS/a=c&&(a??b) (0.00s)
    --- PASS: TestJS/a=(a||b)??(c||d) (0.00s)
    --- PASS: TestJS/a=(a&&b)??(c&&d) (0.00s)
    --- PASS: TestJS/a=(a??b)??(c??d) (0.00s)
    --- PASS: TestJS/a=(a||b)||(c||d) (0.00s)
    --- PASS: TestJS/a=!(!b) (0.00s)
    --- PASS: TestJS/a=(b()) (0.00s)
    --- PASS: TestJS/a=(b)?.(c,d) (0.00s)
    --- PASS: TestJS/a=(b,c)?.(d) (0.00s)
    --- PASS: TestJS/a=(b?c:e)?.(d) (0.00s)
    --- PASS: TestJS/a=b?c:c (0.00s)
    --- PASS: TestJS/a=b?b:c=f (0.00s)
    --- PASS: TestJS/a=b||(c=f) (0.00s)
    --- PASS: TestJS/a=(-5)**3 (0.00s)
    --- PASS: TestJS/a=5**(-3) (0.00s)
    --- PASS: TestJS/a=(-(+5))**3 (0.00s)
    --- PASS: TestJS/a=(b,c)+3 (0.00s)
    --- PASS: TestJS/(a,b)&&c (0.00s)
    --- PASS: TestJS/function*x(){a=(yield_b)} (0.00s)
    --- PASS: TestJS/function*x(){a=yield_(yield_b)} (0.00s)
    --- PASS: TestJS/if((a))while((b)); (0.00s)
    --- PASS: TestJS/({a}=5) (0.00s)
    --- PASS: TestJS/({a:a}=5) (0.00s)
    --- PASS: TestJS/({a:"a"}=5) (0.00s)
    --- PASS: TestJS/(function(){}) (0.00s)
    --- PASS: TestJS/(function(){}()) (0.00s)
    --- PASS: TestJS/(function(){})() (0.00s)
    --- PASS: TestJS/(function(){})();x=5;f=6 (0.00s)
    --- PASS: TestJS/(async_function(){}) (0.00s)
    --- PASS: TestJS/(class_a{}) (0.00s)
    --- PASS: TestJS/(let_[a]) (0.00s)
    --- PASS: TestJS/x=(function(){}) (0.00s)
    --- PASS: TestJS/x=(function(){}()) (0.00s)
    --- PASS: TestJS/x=(function(){})() (0.00s)
    --- PASS: TestJS/x=(function(){}).a (0.00s)
    --- PASS: TestJS/function_g(){await(x+y)} (0.00s)
    --- PASS: TestJS/async_function_g(){await(x+y)} (0.00s)
    --- PASS: TestJS/function_g(){await(fun()())} (0.00s)
    --- PASS: TestJS/async_function_g(){await(fun()())} (0.00s)
    --- PASS: TestJS/function_g(){await((fun())())} (0.00s)
    --- PASS: TestJS/a=1+"2"+(3+4) (0.00s)
    --- PASS: TestJS/(-1)() (0.00s)
    --- PASS: TestJS/(-1)(-2) (0.00s)
    --- PASS: TestJS/(+new_Date).toString(32) (0.00s)
    --- PASS: TestJS/(2).toFixed(0) (0.00s)
    --- PASS: TestJS/(0.2).toFixed(0) (0.00s)
    --- PASS: TestJS/(2e-8).toFixed(0) (0.00s)
    --- PASS: TestJS/(-2).toFixed(0) (0.00s)
    --- PASS: TestJS/(a)=>((b)=>c) (0.00s)
    --- PASS: TestJS/function_f(a=(3+2)){a} (0.00s)
    --- PASS: TestJS/function*a(){yield_a.b} (0.00s)
    --- PASS: TestJS/function*a(){(yield_a).b} (0.00s)
    --- PASS: TestJS/function*a(){yield_a["-"]} (0.00s)
    --- PASS: TestJS/function*a(){(yield_a)["-"]} (0.00s)
    --- PASS: TestJS/new(a(b)) (0.00s)
    --- PASS: TestJS/new(new_a) (0.00s)
    --- PASS: TestJS/new_new_a()() (0.00s)
    --- PASS: TestJS/new(new_a(b)) (0.00s)
    --- PASS: TestJS/new(a(b))(c) (0.00s)
    --- PASS: TestJS/new(a(b).c)(d) (0.00s)
    --- PASS: TestJS/new(a(b)[5])(d) (0.00s)
    --- PASS: TestJS/new(a(b)`tmpl`)(d) (0.00s)
    --- PASS: TestJS/new(a(b)).c(d) (0.00s)
    --- PASS: TestJS/new(a(b))[5](d) (0.00s)
    --- PASS: TestJS/new(a(b))`tmpl`(d) (0.00s)
    --- PASS: TestJS/new_a().b(c) (0.00s)
    --- PASS: TestJS/(new_a).b(c) (0.00s)
    --- PASS: TestJS/(new_a.b).c(d) (0.00s)
    --- PASS: TestJS/(new_a(b)).c(d) (0.00s)
    --- PASS: TestJS/(new_a().b).c(d) (0.00s)
    --- PASS: TestJS/new_a() (0.00s)
    --- PASS: TestJS/new_a()() (0.00s)
    --- PASS: TestJS/new(a.b)instanceof_c (0.00s)
    --- PASS: TestJS/new(a[b])instanceof_c (0.00s)
    --- PASS: TestJS/new(a`tmpl`)instanceof_c (0.00s)
    --- PASS: TestJS/(a()).b(c) (0.00s)
    --- PASS: TestJS/(a()[5]).b(c) (0.00s)
    --- PASS: TestJS/(a()`tmpl`).b(c) (0.00s)
    --- PASS: TestJS/(a?.b).c(d) (0.00s)
    --- PASS: TestJS/(a?.(c)).d(e) (0.00s)
    --- PASS: TestJS/class_a_extends_(new_b){} (0.00s)
    --- PASS: TestJS/(new.target) (0.00s)
    --- PASS: TestJS/(import.meta) (0.00s)
    --- PASS: TestJS/(`tmpl`) (0.00s)
    --- PASS: TestJS/(a`tmpl`) (0.00s)
    --- PASS: TestJS/a=-(b=5) (0.00s)
    --- PASS: TestJS/f({},(a=5,b)) (0.00s)
    --- PASS: TestJS/for(var_a=(b_in_c);;); (0.00s)
    --- PASS: TestJS/(1,2,a=3)&&b (0.00s)
    --- PASS: TestJS/(1,2,a||3)&&b (0.00s)
    --- PASS: TestJS/(1,2,a??3)&&b (0.00s)
    --- PASS: TestJS/(1,2,a&&3)&&b (0.00s)
    --- PASS: TestJS/(1,2,a|3)&&b (0.00s)
    --- PASS: TestJS/(a,b)?c:b (0.00s)
    --- PASS: TestJS/(a,b)?c:d (0.00s)
    --- PASS: TestJS/f(...a,...b) (0.00s)
    --- PASS: TestJS/a?true:false (0.00s)
    --- PASS: TestJS/a==b?true:false (0.00s)
    --- PASS: TestJS/!a?true:false (0.00s)
    --- PASS: TestJS/a?false:true (0.00s)
    --- PASS: TestJS/!a?false:true (0.00s)
    --- PASS: TestJS/a?!0:!1 (0.00s)
    --- PASS: TestJS/a?0:1 (0.00s)
    --- PASS: TestJS/!!a?0:1 (0.00s)
    --- PASS: TestJS/a&&b?!1:!0 (0.00s)
    --- PASS: TestJS/a&&b?!0:!1 (0.00s)
    --- PASS: TestJS/a?true:5 (0.00s)
    --- PASS: TestJS/a?5:false (0.00s)
    --- PASS: TestJS/!a?true:5 (0.00s)
    --- PASS: TestJS/!a?5:false (0.00s)
    --- PASS: TestJS/a==b?true:5 (0.00s)
    --- PASS: TestJS/a!=b?true:5 (0.00s)
    --- PASS: TestJS/a==b?false:5 (0.00s)
    --- PASS: TestJS/a!=b?false:5 (0.00s)
    --- PASS: TestJS/a===b?false:5 (0.00s)
    --- PASS: TestJS/a!==b?false:5 (0.00s)
    --- PASS: TestJS/a==b?5:true (0.00s)
    --- PASS: TestJS/a==b?5:false (0.00s)
    --- PASS: TestJS/a<b?5:true (0.00s)
    --- PASS: TestJS/!(a<b)?5:true (0.00s)
    --- PASS: TestJS/!true?5:true (0.00s)
    --- PASS: TestJS/true?a:b (0.00s)
    --- PASS: TestJS/false?a:b (0.00s)
    --- PASS: TestJS/!false?a:b (0.00s)
    --- PASS: TestJS/!!false?a:b (0.00s)
    --- PASS: TestJS/!!!false?a:b (0.00s)
    --- PASS: TestJS/undefined?a:b (0.00s)
    --- PASS: TestJS/NaN?a:b (0.00s)
    --- PASS: TestJS/1?a:b (0.00s)
    --- PASS: TestJS/0.00e100?a:b (0.00s)
    --- PASS: TestJS/0x00?a:b (0.00s)
    --- PASS: TestJS/0B00?a:b (0.00s)
    --- PASS: TestJS/0o00?a:b (0.00s)
    --- PASS: TestJS/0n?a:b (0.00s)
    --- PASS: TestJS/!0 (0.00s)
    --- PASS: TestJS/!42 (0.00s)
    --- PASS: TestJS/!"str" (0.00s)
    --- PASS: TestJS/!/regexp/ (0.00s)
    --- PASS: TestJS/typeof_a==='object' (0.00s)
    --- PASS: TestJS/typeof_a!=='object' (0.00s)
    --- PASS: TestJS/'object'===typeof_a (0.00s)
    --- PASS: TestJS/'object'!==typeof_a (0.00s)
    --- PASS: TestJS/typeof_a===b (0.00s)
    --- PASS: TestJS/a!=null?a:b (0.00s)
    --- PASS: TestJS/a==null?b:a (0.00s)
    --- PASS: TestJS/a!=undefined?a:b (0.00s)
    --- PASS: TestJS/a==undefined?b:a (0.00s)
    --- PASS: TestJS/a==null?true:a (0.00s)
    --- PASS: TestJS/null==a?true:a (0.00s)
    --- PASS: TestJS/a!=null?a:true (0.00s)
    --- PASS: TestJS/a==undefined?true:a (0.00s)
    --- PASS: TestJS/a!=undefined?a:true (0.00s)
    --- PASS: TestJS/a?a:b (0.00s)
    --- PASS: TestJS/a?b:a (0.00s)
    --- PASS: TestJS/a&&=b (0.00s)
    --- PASS: TestJS/a||=b (0.00s)
    --- PASS: TestJS/a??=b (0.00s)
    --- PASS: TestJS/a==false (0.00s)
    --- PASS: TestJS/a===false (0.00s)
    --- PASS: TestJS/!(a||b) (0.00s)
    --- PASS: TestJS/!(a&&b) (0.00s)
    --- PASS: TestJS/!(a&&b)&&c (0.00s)
    --- PASS: TestJS/c&&!(a&&b===5) (0.00s)
    --- PASS: TestJS/c&&!(!a&&b!==5) (0.00s)
    --- PASS: TestJS/c&&!(a==3&&b!==5) (0.00s)
    --- PASS: TestJS/!(a>=0&&a<=1||a>=2&&a<=3) (0.00s)
    --- PASS: TestJS/a===false||b===true?false:true (0.00s)
    --- PASS: TestJS/async_function_g(){await_x+y} (0.00s)
    --- PASS: TestJS/a={"property":_val1,_"2":_val2,_"3name":_val3}; (0.00s)
    --- PASS: TestJS/()_=>_{_const_v=6;_x={v}_} (0.00s)
    --- PASS: TestJS/a=obj["if"] (0.00s)
    --- PASS: TestJS/a=obj["2"] (0.00s)
    --- PASS: TestJS/a=obj["3name"] (0.00s)
    --- PASS: TestJS/a=b`tmpl${a?b:b}tmpl` (0.00s)
    --- PASS: TestJS/a=b?.[c] (0.00s)
    --- PASS: TestJS/a=b.#c (0.00s)
    --- PASS: TestJS/a=b().#c (0.00s)
    --- PASS: TestJS/a=b?.#c (0.00s)
    --- PASS: TestJS/a={b(c){c}} (0.00s)
    --- PASS: TestJS/a(b,...c) (0.00s)
    --- PASS: TestJS/let_a="string";a (0.00s)
    --- PASS: TestJS/f((a,b)||d) (0.00s)
    --- PASS: TestJS/b=5;return_a+b (0.00s)
    --- PASS: TestJS/b=5;throw_a+b (0.00s)
    --- PASS: TestJS/a();b();return_c() (0.00s)
    --- PASS: TestJS/a();b();throw_c() (0.00s)
    --- PASS: TestJS/a=b;if(a){return_a}else_return_b (0.00s)
    --- PASS: TestJS/a=5;if(b)while(c); (0.00s)
    --- PASS: TestJS/a=5;while(b)c() (0.00s)
    --- PASS: TestJS/a=5;while(b){c()} (0.00s)
    --- PASS: TestJS/a=5;for(;b;)c() (0.00s)
    --- PASS: TestJS/a=5;for(b=4;b;)c() (0.00s)
    --- PASS: TestJS/a_in_5;for(b=4;b;)c() (0.00s)
    --- PASS: TestJS/var_a=5;for(;a;)c() (0.00s)
    --- PASS: TestJS/let_a=5;for(;a;)c() (0.00s)
    --- PASS: TestJS/var_a=b_in_c;for(;a;)c() (0.00s)
    --- PASS: TestJS/var_a=5;for(var_a=6,b;b;)c() (0.00s)
    --- PASS: TestJS/var_a=5;for(var_a,b;b;)c() (0.00s)
    --- PASS: TestJS/var_a=5;while(a)c() (0.00s)
    --- PASS: TestJS/var_a=5;while(a){c()} (0.00s)
    --- PASS: TestJS/let_a=5;while(a)c() (0.00s)
    --- PASS: TestJS/a=5;for(var_b=4;b;)c() (0.00s)
    --- PASS: TestJS/a=5;switch(b=4){} (0.00s)
    --- PASS: TestJS/a=5;with(b=4){} (0.00s)
    --- PASS: TestJS/(function(){})();(function(){})() (0.00s)
    --- PASS: TestJS//\\\/\[/ (0.00s)
    --- PASS: TestJS//[\\\]]/ (0.00s)
    --- PASS: TestJS//[\[]/ (0.00s)
    --- PASS: TestJS//\.\cA\x10\u0010\p{x}\P{x}\0\f\v\n\r\t\S\s\W\w\D\d\b\B\k/ (0.00s)
    --- PASS: TestJS//\^\|\(\)\1\*\+\?\{\$/ (0.00s)
    --- PASS: TestJS//[^\-]/ (0.00s)
    --- PASS: TestJS//[^\-\-]/ (0.00s)
    --- PASS: TestJS//[\^\-\-]/ (0.00s)
    --- PASS: TestJS//[^\-\-\-]/ (0.00s)
    --- PASS: TestJS//[^a-b\-]/ (0.00s)
    --- PASS: TestJS//[^a-b\-\-]/ (0.00s)
    --- PASS: TestJS//[^a-b\-\-\-]/ (0.00s)
    --- PASS: TestJS//[^a\-\--\-\-\-]/ (0.00s)
    --- PASS: TestJS/let_o=null;try{o=(o?.a).b||"FAIL"}catch(x){}console.log(o||"PASS") (0.00s)
    --- PASS: TestJS/1..a (0.00s)
    --- PASS: TestJS/1.5.a (0.00s)
    --- PASS: TestJS/1e4.a (0.00s)
    --- PASS: TestJS/t0.a (0.00s)
    --- PASS: TestJS/for(;a_<_!--script;); (0.00s)
    --- PASS: TestJS/for(;a_<_/script>/;); (0.00s)
    --- PASS: TestJS/a<<!--script (0.00s)
    --- PASS: TestJS/a<</script>/ (0.00s)
    --- PASS: TestJS/function_f(a,b){a();for(const_c_of_b){const_b=0}} (0.00s)
    --- PASS: TestJS/return_a,b,void_0 (0.00s)
    --- PASS: TestJS/var_arr=[];var_slice=arr.slice;var_concat=arr.concat;var_push=arr.push;var_indexOf=arr.indexOf;var_class2type={}; (0.00s)
    --- PASS: TestJS/var_arr=[];var_class2type={};a=5;var_rlocalProtocol=0 (0.00s)
    --- PASS: TestJS/a=b;if(!o)return_c;return_d (0.00s)
    --- PASS: TestJS/({"":a}) (0.00s)
    --- PASS: TestJS/a[""] (0.00s)
    --- PASS: TestJS/function_f(){;} (0.00s)
    --- PASS: TestJS/0xeb00000000 (0.00s)
    --- PASS: TestJS/export{a,} (0.00s)
    --- PASS: TestJS/var_D;var{U,W,W}=y (0.00s)
    --- PASS: TestJS/var_A;var_b=(function(){var_e;})=c,d (0.00s)
    --- PASS: TestJS/var_a=/\s?auto?\s?/i_var_b;a,b (0.00s)
    --- PASS: TestJS/false`string` (0.00s)
    --- PASS: TestJS/x_/_/\d+/.exec(s)[0] (0.00s)
    --- PASS: TestJS/()=>{return{a}} (0.00s)
    --- PASS: TestJS/()=>({a}) (0.00s)
    --- PASS: TestJS/function_f(){if(a){return_1}else_if(b){return_2}return_3} (0.00s)
    --- PASS: TestJS/new_RegExp('\xAA\xB5') (0.00s)
    --- PASS: TestJS/for(var_a;;)a();var_b=5 (0.00s)
    --- PASS: TestJS/if(e?0:n=1,o=2){o.a} (0.00s)
    --- PASS: TestJS/const_a=(a,b)=>({...a,b}) (0.00s)
    --- PASS: TestJS/if(!a)debugger; (0.00s)
    --- PASS: TestJS/export_function_a(b){b} (0.00s)
    --- PASS: TestJS/switch(a){case_0:b=c;d=e} (0.00s)
    --- PASS: TestJS/if(a){const_b=0} (0.00s)
    --- PASS: TestJS/()=>({a(){b=!b}}) (0.00s)
    --- PASS: TestJS/var_a=1;function_f(){return_1}var{min,max}=Math;function_g(){return_2} (0.00s)
    --- PASS: TestJS/const_f=x=>void_console.log(x) (0.00s)
    --- PASS: TestJS/(function(){var_a=b;var_c=d.x,e=f.y})() (0.00s)
    --- PASS: TestJS/var_a=1;g();a=2;let_b=3 (0.00s)
=== RUN   TestJSVarRenaming
=== RUN   TestJSVarRenaming/x=function(){var_name;name}
=== RUN   TestJSVarRenaming/x=function(){var_once,twice;once,twice++}
=== RUN   TestJSVarRenaming/x=function(){try{var_x;x}catch(y){x}}
=== RUN   TestJSVarRenaming/x=function(){try{var_x;x}catch(x){x}}
=== RUN   TestJSVarRenaming/x=function(){function_name(){}}
=== RUN   TestJSVarRenaming/x=function_name(){}
=== RUN   TestJSVarRenaming/x=function(){let_a;{let_b;b,a}}
=== RUN   TestJSVarRenaming/x=function({foo,_bar}){}
=== RUN   TestJSVarRenaming/x=function(){class_Wheel{}}
=== RUN   TestJSVarRenaming/x=function(){function_name(arg1,_arg2){return_arg1,_arg2}}
=== RUN   TestJSVarRenaming/x=function(){function_name(arg1,_arg2){return_arg1,_arg2}_return_arg1}
=== RUN   TestJSVarRenaming/x=function(){function_name(arg1,_arg2){return_arg1,_arg2}_return_a}
=== RUN   TestJSVarRenaming/x=function(){function_add(l,r){return_add(l,r)}function_nadd(l,r){return-add(l,r)}}
=== RUN   TestJSVarRenaming/function_a(){var_b;b}
=== RUN   TestJSVarRenaming/!function(){x=function(){return_fun()};var_fun=function(){return_0}}
=== RUN   TestJSVarRenaming/!function(){var_x=function(){return_y};const_y=5;x,y}
=== RUN   TestJSVarRenaming/!function(){if(1){const_x=5;x;5}var_y=function(){return_x};y}
=== RUN   TestJSVarRenaming/!function(){var_x=function(){return_y};x;if(1){const_y=5;y;5}}
=== RUN   TestJSVarRenaming/!function(){var_x=function(){return_y};x;if(z)var_y=5}
=== RUN   TestJSVarRenaming/!function(){var_x=function(){return_y};x;if(z){var_y=5;5}}
=== RUN   TestJSVarRenaming/!function(){var_x,y,z=(x,y)=>x+y;x,y,z}
=== RUN   TestJSVarRenaming/!function(){var_await;print({await});}
=== RUN   TestJSVarRenaming/function_a(){var_name;_return_{name}}
=== RUN   TestJSVarRenaming/function_a(){try{}catch(arg){arg}}
=== RUN   TestJSVarRenaming/function_a(){var_name,z;z;try{}catch(name){var_name}}
=== RUN   TestJSVarRenaming/function_a(){var_name,z;z;try{}catch(arg){var_name}}
=== RUN   TestJSVarRenaming/function_a(b){function_c(d){b[d]}}
=== RUN   TestJSVarRenaming/function_r(o){function_l(t){if(!z[t]){if(!o[t]);}}}
=== RUN   TestJSVarRenaming/!function(a){a;for(var_b=0;;);};var_c;var_d;
=== RUN   TestJSVarRenaming/!function(){var_b;b;{(T=x),T}{var_T}}
=== RUN   TestJSVarRenaming/var_T;T;!function(){var_b;b;{(T=x),T}{var_T}}
=== RUN   TestJSVarRenaming/!function(){let_a=b,b=c,c=d,d=e,e=f,f=g,g=h,h=a,j;for(let_i=0;;)j=4}
=== RUN   TestJSVarRenaming/function_a(){var_name;with(z){name}}_function_b(){var_name;name}
=== RUN   TestJSVarRenaming/!function(){var_name;{name;!function(){name;var_other;other}}}
=== RUN   TestJSVarRenaming/name=function(){var_a001,a002,a003,a004,a005,a006,a007,a008,a009,a010,a011,a012,a013,a014,a015,a016,a017,a018,a019,a020,a021,a022,a023,a024,a025,a026,a027,a028,a029,a030,a031,a032,a033,a034,a035,a036,a037,a038,a039,a040,a041,a042,a043,a044,a045,a046,a047,a048,a049,a050,a051,a052,a053,a054,a055,a056,a057,a058,a059,a060,a061,a062,a063,a064,a065,a066,a067,a068,a069,a070,a071,a072,a073,a074,a075,a076,a077,a078,a079,a080,a081,a082,a083,a084,a085,a086,a087,a088,a089,a090,a091,a092,a093,a094,a095,a096,a097,a098,a099,a100,a101,a102,a103,a104,a105,a106,a107,a108,a109,a110,a111,a112,a113,a114,a115,a116,a117,a118,a119;a001,a002,a003,a004,a005,a006,a007,a008,a009,a010,a011,a012,a013,a014,a015,a016,a017,a018,a019,a020,a021,a022,a023,a024,a025,a026,a027,a028,a029,a030,a031,a032,a033,a034,a035,a036,a037,a038,a039,a040,a041,a042,a043,a044,a045,a046,a047,a048,a049,a050,a051,a052,a053,a054,a055,a056,a057,a058,a059,a060,a061,a062,a063,a064,a065,a066,a067,a068,a069,a070,a071,a072,a073,a074,a075,a076,a077,a078,a079,a080,a081,a082,a083,a084,a085,a086,a087,a088,a089,a090,a091,a092,a093,a094,a095,a096,a097,a098,a099,a100,a101,a102,a103,a104,a105,a106,a107,a108,a109,a110,a111,a112,a113,a114,a115,a116,a117,a118,a119}
=== RUN   TestJSVarRenaming/a=>{for(let_b_of_c){b,a;{var_d}}}
=== RUN   TestJSVarRenaming/function_f(a){let_b=0;if(a===0){return_0}else{let_b=3;return_b}}
=== RUN   TestJSVarRenaming/!function(a){let_b=0;if(a===0){return_0}else{let_b=3;return_b}}
=== RUN   TestJSVarRenaming/a=>{let_b=0;if(a===0){return_0}else{let_b=3;return_b}}
=== RUN   TestJSVarRenaming/{let_b=0;if(a===0){return_0}else{let_b=3;return_b}}
=== RUN   TestJSVarRenaming/class_x{f(a){let_b=0;if(a===0){return_0}else{let_b=3;return_b}}}
=== RUN   TestJSVarRenaming/for(;;){let_b=0;if(a===0){return_0}else{let_b=3;return_b}}
=== RUN   TestJSVarRenaming/try{let_b=0;if(a===0){return_0}else{let_b=3;return_b}}catch{}
=== RUN   TestJSVarRenaming/let_a=0;switch(a){case_0:let_b=1;case_1:let_c=2}
=== RUN   TestJSVarRenaming/({a:b=1}={})=>b
=== RUN   TestJSVarRenaming/()=>{var_a;if(x){const_b=0;while(true);}}
=== RUN   TestJSVarRenaming/(e,s)=>{e=>0,s(e(s))}
--- PASS: TestJSVarRenaming (0.00s)
    --- PASS: TestJSVarRenaming/x=function(){var_name;name} (0.00s)
    --- PASS: TestJSVarRenaming/x=function(){var_once,twice;once,twice++} (0.00s)
    --- PASS: TestJSVarRenaming/x=function(){try{var_x;x}catch(y){x}} (0.00s)
    --- PASS: TestJSVarRenaming/x=function(){try{var_x;x}catch(x){x}} (0.00s)
    --- PASS: TestJSVarRenaming/x=function(){function_name(){}} (0.00s)
    --- PASS: TestJSVarRenaming/x=function_name(){} (0.00s)
    --- PASS: TestJSVarRenaming/x=function(){let_a;{let_b;b,a}} (0.00s)
    --- PASS: TestJSVarRenaming/x=function({foo,_bar}){} (0.00s)
    --- PASS: TestJSVarRenaming/x=function(){class_Wheel{}} (0.00s)
    --- PASS: TestJSVarRenaming/x=function(){function_name(arg1,_arg2){return_arg1,_arg2}} (0.00s)
    --- PASS: TestJSVarRenaming/x=function(){function_name(arg1,_arg2){return_arg1,_arg2}_return_arg1} (0.00s)
    --- PASS: TestJSVarRenaming/x=function(){function_name(arg1,_arg2){return_arg1,_arg2}_return_a} (0.00s)
    --- PASS: TestJSVarRenaming/x=function(){function_add(l,r){return_add(l,r)}function_nadd(l,r){return-add(l,r)}} (0.00s)
    --- PASS: TestJSVarRenaming/function_a(){var_b;b} (0.00s)
    --- PASS: TestJSVarRenaming/!function(){x=function(){return_fun()};var_fun=function(){return_0}} (0.00s)
    --- PASS: TestJSVarRenaming/!function(){var_x=function(){return_y};const_y=5;x,y} (0.00s)
    --- PASS: TestJSVarRenaming/!function(){if(1){const_x=5;x;5}var_y=function(){return_x};y} (0.00s)
    --- PASS: TestJSVarRenaming/!function(){var_x=function(){return_y};x;if(1){const_y=5;y;5}} (0.00s)
    --- PASS: TestJSVarRenaming/!function(){var_x=function(){return_y};x;if(z)var_y=5} (0.00s)
    --- PASS: TestJSVarRenaming/!function(){var_x=function(){return_y};x;if(z){var_y=5;5}} (0.00s)
    --- PASS: TestJSVarRenaming/!function(){var_x,y,z=(x,y)=>x+y;x,y,z} (0.00s)
    --- PASS: TestJSVarRenaming/!function(){var_await;print({await});} (0.00s)
    --- PASS: TestJSVarRenaming/function_a(){var_name;_return_{name}} (0.00s)
    --- PASS: TestJSVarRenaming/function_a(){try{}catch(arg){arg}} (0.00s)
    --- PASS: TestJSVarRenaming/function_a(){var_name,z;z;try{}catch(name){var_name}} (0.00s)
    --- PASS: TestJSVarRenaming/function_a(){var_name,z;z;try{}catch(arg){var_name}} (0.00s)
    --- PASS: TestJSVarRenaming/function_a(b){function_c(d){b[d]}} (0.00s)
    --- PASS: TestJSVarRenaming/function_r(o){function_l(t){if(!z[t]){if(!o[t]);}}} (0.00s)
    --- PASS: TestJSVarRenaming/!function(a){a;for(var_b=0;;);};var_c;var_d; (0.00s)
    --- PASS: TestJSVarRenaming/!function(){var_b;b;{(T=x),T}{var_T}} (0.00s)
    --- PASS: TestJSVarRenaming/var_T;T;!function(){var_b;b;{(T=x),T}{var_T}} (0.00s)
    --- PASS: TestJSVarRenaming/!function(){let_a=b,b=c,c=d,d=e,e=f,f=g,g=h,h=a,j;for(let_i=0;;)j=4} (0.00s)
    --- PASS: TestJSVarRenaming/function_a(){var_name;with(z){name}}_function_b(){var_name;name} (0.00s)
    --- PASS: TestJSVarRenaming/!function(){var_name;{name;!function(){name;var_other;other}}} (0.00s)
    --- PASS: TestJSVarRenaming/name=function(){var_a001,a002,a003,a004,a005,a006,a007,a008,a009,a010,a011,a012,a013,a014,a015,a016,a017,a018,a019,a020,a021,a022,a023,a024,a025,a026,a027,a028,a029,a030,a031,a032,a033,a034,a035,a036,a037,a038,a039,a040,a041,a042,a043,a044,a045,a046,a047,a048,a049,a050,a051,a052,a053,a054,a055,a056,a057,a058,a059,a060,a061,a062,a063,a064,a065,a066,a067,a068,a069,a070,a071,a072,a073,a074,a075,a076,a077,a078,a079,a080,a081,a082,a083,a084,a085,a086,a087,a088,a089,a090,a091,a092,a093,a094,a095,a096,a097,a098,a099,a100,a101,a102,a103,a104,a105,a106,a107,a108,a109,a110,a111,a112,a113,a114,a115,a116,a117,a118,a119;a001,a002,a003,a004,a005,a006,a007,a008,a009,a010,a011,a012,a013,a014,a015,a016,a017,a018,a019,a020,a021,a022,a023,a024,a025,a026,a027,a028,a029,a030,a031,a032,a033,a034,a035,a036,a037,a038,a039,a040,a041,a042,a043,a044,a045,a046,a047,a048,a049,a050,a051,a052,a053,a054,a055,a056,a057,a058,a059,a060,a061,a062,a063,a064,a065,a066,a067,a068,a069,a070,a071,a072,a073,a074,a075,a076,a077,a078,a079,a080,a081,a082,a083,a084,a085,a086,a087,a088,a089,a090,a091,a092,a093,a094,a095,a096,a097,a098,a099,a100,a101,a102,a103,a104,a105,a106,a107,a108,a109,a110,a111,a112,a113,a114,a115,a116,a117,a118,a119} (0.00s)
    --- PASS: TestJSVarRenaming/a=>{for(let_b_of_c){b,a;{var_d}}} (0.00s)
    --- PASS: TestJSVarRenaming/function_f(a){let_b=0;if(a===0){return_0}else{let_b=3;return_b}} (0.00s)
    --- PASS: TestJSVarRenaming/!function(a){let_b=0;if(a===0){return_0}else{let_b=3;return_b}} (0.00s)
    --- PASS: TestJSVarRenaming/a=>{let_b=0;if(a===0){return_0}else{let_b=3;return_b}} (0.00s)
    --- PASS: TestJSVarRenaming/{let_b=0;if(a===0){return_0}else{let_b=3;return_b}} (0.00s)
    --- PASS: TestJSVarRenaming/class_x{f(a){let_b=0;if(a===0){return_0}else{let_b=3;return_b}}} (0.00s)
    --- PASS: TestJSVarRenaming/for(;;){let_b=0;if(a===0){return_0}else{let_b=3;return_b}} (0.00s)
    --- PASS: TestJSVarRenaming/try{let_b=0;if(a===0){return_0}else{let_b=3;return_b}}catch{} (0.00s)
    --- PASS: TestJSVarRenaming/let_a=0;switch(a){case_0:let_b=1;case_1:let_c=2} (0.00s)
    --- PASS: TestJSVarRenaming/({a:b=1}={})=>b (0.00s)
    --- PASS: TestJSVarRenaming/()=>{var_a;if(x){const_b=0;while(true);}} (0.00s)
    --- PASS: TestJSVarRenaming/(e,s)=>{e=>0,s(e(s))} (0.00s)
=== RUN   TestReaderError
--- PASS: TestReaderError (0.00s)
=== RUN   TestWriterError
--- PASS: TestWriterError (0.00s)
=== RUN   TestRenamerIndices
--- PASS: TestRenamerIndices (0.02s)
=== RUN   TestBinaryNumber
--- PASS: TestBinaryNumber (0.00s)
=== RUN   TestOctalNumber
--- PASS: TestOctalNumber (0.00s)
=== RUN   TestHexadecimalNumber
--- PASS: TestHexadecimalNumber (0.00s)
=== RUN   TestHasSideEffects
=== RUN   TestHasSideEffects/1
=== RUN   TestHasSideEffects/a
=== RUN   TestHasSideEffects/a++
=== RUN   TestHasSideEffects/a--
=== RUN   TestHasSideEffects/++a
=== RUN   TestHasSideEffects/--a
=== RUN   TestHasSideEffects/delete_a
=== RUN   TestHasSideEffects/!a
=== RUN   TestHasSideEffects/a=5
=== RUN   TestHasSideEffects/a+=5
=== RUN   TestHasSideEffects/a+5
=== RUN   TestHasSideEffects/a()
=== RUN   TestHasSideEffects/a.b
=== RUN   TestHasSideEffects/a.b()
=== RUN   TestHasSideEffects/a().b
=== RUN   TestHasSideEffects/a[b]
=== RUN   TestHasSideEffects/a[b()]
=== RUN   TestHasSideEffects/a()[b]
=== RUN   TestHasSideEffects/a?.b
=== RUN   TestHasSideEffects/a()?.b
=== RUN   TestHasSideEffects/a?.b()
=== RUN   TestHasSideEffects/new_a
=== RUN   TestHasSideEffects/new_a()
--- PASS: TestHasSideEffects (0.00s)
    --- PASS: TestHasSideEffects/1 (0.00s)
    --- PASS: TestHasSideEffects/a (0.00s)
    --- PASS: TestHasSideEffects/a++ (0.00s)
    --- PASS: TestHasSideEffects/a-- (0.00s)
    --- PASS: TestHasSideEffects/++a (0.00s)
    --- PASS: TestHasSideEffects/--a (0.00s)
    --- PASS: TestHasSideEffects/delete_a (0.00s)
    --- PASS: TestHasSideEffects/!a (0.00s)
    --- PASS: TestHasSideEffects/a=5 (0.00s)
    --- PASS: TestHasSideEffects/a+=5 (0.00s)
    --- PASS: TestHasSideEffects/a+5 (0.00s)
    --- PASS: TestHasSideEffects/a() (0.00s)
    --- PASS: TestHasSideEffects/a.b (0.00s)
    --- PASS: TestHasSideEffects/a.b() (0.00s)
    --- PASS: TestHasSideEffects/a().b (0.00s)
    --- PASS: TestHasSideEffects/a[b] (0.00s)
    --- PASS: TestHasSideEffects/a[b()] (0.00s)
    --- PASS: TestHasSideEffects/a()[b] (0.00s)
    --- PASS: TestHasSideEffects/a?.b (0.00s)
    --- PASS: TestHasSideEffects/a()?.b (0.00s)
    --- PASS: TestHasSideEffects/a?.b() (0.00s)
    --- PASS: TestHasSideEffects/new_a (0.00s)
    --- PASS: TestHasSideEffects/new_a() (0.00s)
PASS
ok  	github.com/tdewolff/minify/v2/js	0.038s
=== RUN   TestJSON
=== RUN   TestJSON/#00
=== RUN   TestJSON/{_"a":_[1,_2]_}
=== RUN   TestJSON/[{_"a":_[{"x":_null},_true]_}]
=== RUN   TestJSON/{_"a":_1,_"b":_2_}
=== RUN   TestJSON/1.3e1
=== RUN   TestJSON/1E+03
=== RUN   TestJSON/0.1
=== RUN   TestJSON/-0.1
=== RUN   TestJSON/1.0
--- PASS: TestJSON (0.00s)
    --- PASS: TestJSON/#00 (0.00s)
    --- PASS: TestJSON/{_"a":_[1,_2]_} (0.00s)
    --- PASS: TestJSON/[{_"a":_[{"x":_null},_true]_}] (0.00s)
    --- PASS: TestJSON/{_"a":_1,_"b":_2_} (0.00s)
    --- PASS: TestJSON/1.3e1 (0.00s)
    --- PASS: TestJSON/1E+03 (0.00s)
    --- PASS: TestJSON/0.1 (0.00s)
    --- PASS: TestJSON/-0.1 (0.00s)
    --- PASS: TestJSON/1.0 (0.00s)
=== RUN   TestJSON_IgnoreNumbers
=== RUN   TestJSON_IgnoreNumbers/#00
=== RUN   TestJSON_IgnoreNumbers/{_"a":_[1,_2]_}
=== RUN   TestJSON_IgnoreNumbers/[{_"a":_[{"x":_null},_true]_}]
=== RUN   TestJSON_IgnoreNumbers/{_"a":_1,_"b":_2_}
=== RUN   TestJSON_IgnoreNumbers/{_"a":_1___________,_"b":_2_}
=== RUN   TestJSON_IgnoreNumbers/1.3e1
=== RUN   TestJSON_IgnoreNumbers/1E+03
=== RUN   TestJSON_IgnoreNumbers/0.1
=== RUN   TestJSON_IgnoreNumbers/-0.1
=== RUN   TestJSON_IgnoreNumbers/1.0
=== RUN   TestJSON_IgnoreNumbers/10000
--- PASS: TestJSON_IgnoreNumbers (0.00s)
    --- PASS: TestJSON_IgnoreNumbers/#00 (0.00s)
    --- PASS: TestJSON_IgnoreNumbers/{_"a":_[1,_2]_} (0.00s)
    --- PASS: TestJSON_IgnoreNumbers/[{_"a":_[{"x":_null},_true]_}] (0.00s)
    --- PASS: TestJSON_IgnoreNumbers/{_"a":_1,_"b":_2_} (0.00s)
    --- PASS: TestJSON_IgnoreNumbers/{_"a":_1___________,_"b":_2_} (0.00s)
    --- PASS: TestJSON_IgnoreNumbers/1.3e1 (0.00s)
    --- PASS: TestJSON_IgnoreNumbers/1E+03 (0.00s)
    --- PASS: TestJSON_IgnoreNumbers/0.1 (0.00s)
    --- PASS: TestJSON_IgnoreNumbers/-0.1 (0.00s)
    --- PASS: TestJSON_IgnoreNumbers/1.0 (0.00s)
    --- PASS: TestJSON_IgnoreNumbers/10000 (0.00s)
=== RUN   TestReaderErrors
--- PASS: TestReaderErrors (0.00s)
=== RUN   TestWriterErrors
=== RUN   TestWriterErrors/{"key":[100,200]}_[0_1_2_3_4_5_7_8]
=== RUN   TestWriterErrors/{"key":[100,200]}_[0_1_2_3_4_5_7_8]#01
=== RUN   TestWriterErrors/{"key":[100,200]}_[0_1_2_3_4_5_7_8]#02
=== RUN   TestWriterErrors/{"key":[100,200]}_[0_1_2_3_4_5_7_8]#03
=== RUN   TestWriterErrors/{"key":[100,200]}_[0_1_2_3_4_5_7_8]#04
=== RUN   TestWriterErrors/{"key":[100,200]}_[0_1_2_3_4_5_7_8]#05
=== RUN   TestWriterErrors/{"key":[100,200]}_[0_1_2_3_4_5_7_8]#06
=== RUN   TestWriterErrors/{"key":[100,200]}_[0_1_2_3_4_5_7_8]#07
--- PASS: TestWriterErrors (0.00s)
    --- PASS: TestWriterErrors/{"key":[100,200]}_[0_1_2_3_4_5_7_8] (0.00s)
    --- PASS: TestWriterErrors/{"key":[100,200]}_[0_1_2_3_4_5_7_8]#01 (0.00s)
    --- PASS: TestWriterErrors/{"key":[100,200]}_[0_1_2_3_4_5_7_8]#02 (0.00s)
    --- PASS: TestWriterErrors/{"key":[100,200]}_[0_1_2_3_4_5_7_8]#03 (0.00s)
    --- PASS: TestWriterErrors/{"key":[100,200]}_[0_1_2_3_4_5_7_8]#04 (0.00s)
    --- PASS: TestWriterErrors/{"key":[100,200]}_[0_1_2_3_4_5_7_8]#05 (0.00s)
    --- PASS: TestWriterErrors/{"key":[100,200]}_[0_1_2_3_4_5_7_8]#06 (0.00s)
    --- PASS: TestWriterErrors/{"key":[100,200]}_[0_1_2_3_4_5_7_8]#07 (0.00s)
PASS
ok  	github.com/tdewolff/minify/v2/json	0.002s
=== RUN   TestMinify
--- PASS: TestMinify (0.00s)
PASS
ok  	github.com/tdewolff/minify/v2/minify	0.002s
=== RUN   TestBuffer
--- PASS: TestBuffer (0.00s)
=== RUN   TestAttributes
--- PASS: TestAttributes (0.00s)
=== RUN   TestPathData
=== RUN   TestPathData/M10_10_10_10
=== RUN   TestPathData/M10_10_20_10
=== RUN   TestPathData/M10_10_10_20
=== RUN   TestPathData/M50_50_100_100
=== RUN   TestPathData/m50_50_40_40m50_50
=== RUN   TestPathData/M10_10zM15_15
=== RUN   TestPathData/M50_50H55V55
=== RUN   TestPathData/M10_10L11_10_11_11
=== RUN   TestPathData/M10_10l1_0_0_1
=== RUN   TestPathData/M10_10v1
=== RUN   TestPathData/M10_10L11_11_0_0
=== RUN   TestPathData/M246.614_51.028L246.614-5.665_189.922-5.665
=== RUN   TestPathData/M100,200_C100,100_250,100_250,200_S400,300_400,200
=== RUN   TestPathData/M200,300_Q400,50_600,300_T1000,300
=== RUN   TestPathData/M300,200_h-150_a150,150_0_1,0_150,-150_z
=== RUN   TestPathData/M10_10_10_10#01
=== RUN   TestPathData/x5_5L10_10
=== RUN   TestPathData/M.0.1
=== RUN   TestPathData/M200.0.1
=== RUN   TestPathData/M0_0a3.28_3.28_0_0_0_3.279_3.28
=== RUN   TestPathData/A1.1.0.0.0.0.2.3
=== RUN   TestPathData/A.0.0.4_0_0.0.3
=== RUN   TestPathData/A1.1.0.0_00.2.3L10_0
=== RUN   TestPathData/A5_5_0_010_0
=== RUN   TestPathData/q6.55_0_10.56-2.93a9.36_9.36_0_004-8_10_10_0_00-3.37-7.83q-3.37-3-9.9-4.79A25.38_25.38_0_0137.76_44
=== RUN   TestPathData/m-3.5498-0.0882q0-5.1924-4.5861-5.1924h-1.819v10.495h1.4662q4.9389-0+4.9389-5.3027z
=== RUN   TestPathData/C10_0_0_10_10_10
=== RUN   TestPathData/M10_10L10_10L20_10z
=== RUN   TestPathData/M10_10t10_0
=== RUN   TestPathData/M10_10T20_10
=== RUN   TestPathData/M10_10T20_10T20_20
=== RUN   TestPathData/M10_10q0_0_10_0
=== RUN   TestPathData/M10_10Q10_10_20_10
=== RUN   TestPathData/M10_10Q20_10_20_10
=== RUN   TestPathData/M10_10Q15_20_20_10Q25_0_30_10
=== RUN   TestPathData/M10_10s0_0_10_0
=== RUN   TestPathData/M10_10S10_10_20_10
=== RUN   TestPathData/M10_10S20_10_20_10
=== RUN   TestPathData/M10_10c0_0_0_0_10_0
=== RUN   TestPathData/M10_10C10_10_10_10_20_10
=== RUN   TestPathData/M10_10C10_10_20_10_20_10
=== RUN   TestPathData/M10_10C20_10_10_10_20_10
=== RUN   TestPathData/M10_10C20_10_20_10_20_10
=== RUN   TestPathData/M10_10C10_20_20_20_20_10C20_0_30_0_30_10
=== RUN   TestPathData/#00
=== RUN   TestPathData/ML
=== RUN   TestPathData/.8.00c0
=== RUN   TestPathData/.1.04h0e6.0e6.0e0.0
=== RUN   TestPathData/M.1.0.0.2Z
=== RUN   TestPathData/A.0.0.0.0.3.2e3.7.0.0.0.0.0.1.3.0.0.0.0.2.3.2.0.0.0.0.20.2e-10.0.0.0.0.0.0.0.0
=== RUN   TestPathData/A.0.0.4.0.0.0.3.0.0.0.0.0.4.2.0.0.0.0.2.0.4.0.0.0.4.2.8.2.0.0.0.2.9.28.0.0.0.0.0.2.3.0.0.0.0.0.0.2.3.2.09e-03.0.0.0.0.8.0.0.0.0.0.0.0
=== RUN   TestPathData/\u007f0z
=== RUN   TestPathData/0a0z
=== RUN   TestPathData/t.3.3.3.3z
--- PASS: TestPathData (0.00s)
    --- PASS: TestPathData/M10_10_10_10 (0.00s)
    --- PASS: TestPathData/M10_10_20_10 (0.00s)
    --- PASS: TestPathData/M10_10_10_20 (0.00s)
    --- PASS: TestPathData/M50_50_100_100 (0.00s)
    --- PASS: TestPathData/m50_50_40_40m50_50 (0.00s)
    --- PASS: TestPathData/M10_10zM15_15 (0.00s)
    --- PASS: TestPathData/M50_50H55V55 (0.00s)
    --- PASS: TestPathData/M10_10L11_10_11_11 (0.00s)
    --- PASS: TestPathData/M10_10l1_0_0_1 (0.00s)
    --- PASS: TestPathData/M10_10v1 (0.00s)
    --- PASS: TestPathData/M10_10L11_11_0_0 (0.00s)
    --- PASS: TestPathData/M246.614_51.028L246.614-5.665_189.922-5.665 (0.00s)
    --- PASS: TestPathData/M100,200_C100,100_250,100_250,200_S400,300_400,200 (0.00s)
    --- PASS: TestPathData/M200,300_Q400,50_600,300_T1000,300 (0.00s)
    --- PASS: TestPathData/M300,200_h-150_a150,150_0_1,0_150,-150_z (0.00s)
    --- PASS: TestPathData/M10_10_10_10#01 (0.00s)
    --- PASS: TestPathData/x5_5L10_10 (0.00s)
    --- PASS: TestPathData/M.0.1 (0.00s)
    --- PASS: TestPathData/M200.0.1 (0.00s)
    --- PASS: TestPathData/M0_0a3.28_3.28_0_0_0_3.279_3.28 (0.00s)
    --- PASS: TestPathData/A1.1.0.0.0.0.2.3 (0.00s)
    --- PASS: TestPathData/A.0.0.4_0_0.0.3 (0.00s)
    --- PASS: TestPathData/A1.1.0.0_00.2.3L10_0 (0.00s)
    --- PASS: TestPathData/A5_5_0_010_0 (0.00s)
    --- PASS: TestPathData/q6.55_0_10.56-2.93a9.36_9.36_0_004-8_10_10_0_00-3.37-7.83q-3.37-3-9.9-4.79A25.38_25.38_0_0137.76_44 (0.00s)
    --- PASS: TestPathData/m-3.5498-0.0882q0-5.1924-4.5861-5.1924h-1.819v10.495h1.4662q4.9389-0+4.9389-5.3027z (0.00s)
    --- PASS: TestPathData/C10_0_0_10_10_10 (0.00s)
    --- PASS: TestPathData/M10_10L10_10L20_10z (0.00s)
    --- PASS: TestPathData/M10_10t10_0 (0.00s)
    --- PASS: TestPathData/M10_10T20_10 (0.00s)
    --- PASS: TestPathData/M10_10T20_10T20_20 (0.00s)
    --- PASS: TestPathData/M10_10q0_0_10_0 (0.00s)
    --- PASS: TestPathData/M10_10Q10_10_20_10 (0.00s)
    --- PASS: TestPathData/M10_10Q20_10_20_10 (0.00s)
    --- PASS: TestPathData/M10_10Q15_20_20_10Q25_0_30_10 (0.00s)
    --- PASS: TestPathData/M10_10s0_0_10_0 (0.00s)
    --- PASS: TestPathData/M10_10S10_10_20_10 (0.00s)
    --- PASS: TestPathData/M10_10S20_10_20_10 (0.00s)
    --- PASS: TestPathData/M10_10c0_0_0_0_10_0 (0.00s)
    --- PASS: TestPathData/M10_10C10_10_10_10_20_10 (0.00s)
    --- PASS: TestPathData/M10_10C10_10_20_10_20_10 (0.00s)
    --- PASS: TestPathData/M10_10C20_10_10_10_20_10 (0.00s)
    --- PASS: TestPathData/M10_10C20_10_20_10_20_10 (0.00s)
    --- PASS: TestPathData/M10_10C10_20_20_20_20_10C20_0_30_0_30_10 (0.00s)
    --- PASS: TestPathData/#00 (0.00s)
    --- PASS: TestPathData/ML (0.00s)
    --- PASS: TestPathData/.8.00c0 (0.00s)
    --- PASS: TestPathData/.1.04h0e6.0e6.0e0.0 (0.00s)
    --- PASS: TestPathData/M.1.0.0.2Z (0.00s)
    --- PASS: TestPathData/A.0.0.0.0.3.2e3.7.0.0.0.0.0.1.3.0.0.0.0.2.3.2.0.0.0.0.20.2e-10.0.0.0.0.0.0.0.0 (0.00s)
    --- PASS: TestPathData/A.0.0.4.0.0.0.3.0.0.0.0.0.4.2.0.0.0.0.2.0.4.0.0.0.4.2.8.2.0.0.0.2.9.28.0.0.0.0.0.2.3.0.0.0.0.0.0.2.3.2.09e-03.0.0.0.0.8.0.0.0.0.0.0.0 (0.00s)
    --- PASS: TestPathData/\u007f0z (0.00s)
    --- PASS: TestPathData/0a0z (0.00s)
    --- PASS: TestPathData/t.3.3.3.3z (0.00s)
=== RUN   TestPathDataTruncated
=== RUN   TestPathDataTruncated/m100_0_50_50zM100_0z
=== RUN   TestPathDataTruncated/M194.4_16.4C194.4_7.4_187_0_177.9_0_168.8_0_161.5_7.4_161.5_16.4
--- PASS: TestPathDataTruncated (0.00s)
    --- PASS: TestPathDataTruncated/m100_0_50_50zM100_0z (0.00s)
    --- PASS: TestPathDataTruncated/M194.4_16.4C194.4_7.4_187_0_177.9_0_168.8_0_161.5_7.4_161.5_16.4 (0.00s)
=== RUN   TestSVG
=== RUN   TestSVG/<!--_comment_-->
=== RUN   TestSVG/<!DOCTYPE_svg_SYSTEM_"foo.dtd">
=== RUN   TestSVG/<!DOCTYPE_svg_PUBLIC_"-//W3C//DTD_SVG_1.1//EN"_"foo.dtd"_[_<!ENTITY_x_"bar">_]>
=== RUN   TestSVG/<!DOCTYPE_svg_SYSTEM_"foo.dtd">#01
=== RUN   TestSVG/<?xml_version="1.0"_?>
=== RUN   TestSVG/<style>_<![CDATA[_x_]]>_</style>
=== RUN   TestSVG/<style>_<![CDATA[_<<<<_]]>_</style>
=== RUN   TestSVG/<style>_<![CDATA[_<<<<<_]]>_</style>
=== RUN   TestSVG/<style/><![CDATA[_<<<<<_]]>
=== RUN   TestSVG/<svg_version="1.0"></svg>
=== RUN   TestSVG/<svg_version="1.1"_x="0"_y="0px"_width="100%"_height="100%"><path/></svg>
=== RUN   TestSVG/<svg_width="auto"_height="auto"><path/></svg>
=== RUN   TestSVG/<path_x="a">_</path>
=== RUN   TestSVG/<path_x="">_</path>
=== RUN   TestSVG/<path_x="_a_"/>
=== RUN   TestSVG/<path_x="_a___b_"/>
=== RUN   TestSVG/<path_x="5.0px"_y="0%"/>
=== RUN   TestSVG/<svg_viewBox="5.0px_5px_240IN_px"><path/></svg>
=== RUN   TestSVG/<svg_viewBox="5.0!5px"><path/></svg>
=== RUN   TestSVG/<path_d="M_100_100_L_300_100_L_200_100_z"/>
=== RUN   TestSVG/<path_d="M100_-100M200_300z"/>
=== RUN   TestSVG/<path_d="M0.5_0.6_M_-100_0.5z"/>
=== RUN   TestSVG/<path_d="M01.0_0.6_z"/>
=== RUN   TestSVG/<path_d="M20_20l-10-10z"/>
=== RUN   TestSVG/<?xml_version="1.0"_encoding="utf-8"?>
=== RUN   TestSVG/<svg_viewbox="0_0_16_16"><path/></svg>
=== RUN   TestSVG/<g></g>
=== RUN   TestSVG/<g><path/></g>
=== RUN   TestSVG/<g_id="a"><g><path/></g></g>
=== RUN   TestSVG/<path_fill="#ffffff"/>
=== RUN   TestSVG/<path_fill="#fff"/>
=== RUN   TestSVG/<path_fill="white"/>
=== RUN   TestSVG/<path_fill="#ff0000"/>
=== RUN   TestSVG/<rect_x="5"_y="10"_rx="2"_ry="3">
=== RUN   TestSVG/<rect_x="5"_y="10"_height="40"/>
=== RUN   TestSVG/<rect_x="5"_y="10"_width="30"_height="0%"/>
=== RUN   TestSVG/<rect_x="5"_y="10"_width="30%"_height="100%"/>
=== RUN   TestSVG/<svg_contentStyleType="text/json_;_charset=iso-8859-1"><style>{a_:_true}</style></svg>
=== RUN   TestSVG/<metadata><dc:title_/></metadata>
=== RUN   TestSVG/<metadata><dc:title_/>
=== RUN   TestSVG/<foreignObject><foreignObject></foreignObject></foreignObject>
=== RUN   TestSVG/<foreignObject>
=== RUN   TestSVG/<foreignObject/>__text
=== RUN   TestSVG/<foreignObject><foreignObject/></foreignObject>__text
=== RUN   TestSVG/<!DOCTYPE_bla><?xml?><!--_comment_--><metadata/>
=== RUN   TestSVG/<polygon_points="-0.1,"/>
=== RUN   TestSVG/<path_stroke="url(#UPPERCASE)"/>
=== RUN   TestSVG/<rect_height="10"/><path/>
=== RUN   TestSVG/<rect_height="10"><path/></rect>
=== RUN   TestSVG/<foreignObject><div></div></foreignObject>
=== RUN   TestSVG/<0_d=09e9.6e-9e0
=== RUN   TestSVG/<line
--- PASS: TestSVG (0.00s)
    --- PASS: TestSVG/<!--_comment_--> (0.00s)
    --- PASS: TestSVG/<!DOCTYPE_svg_SYSTEM_"foo.dtd"> (0.00s)
    --- PASS: TestSVG/<!DOCTYPE_svg_PUBLIC_"-//W3C//DTD_SVG_1.1//EN"_"foo.dtd"_[_<!ENTITY_x_"bar">_]> (0.00s)
    --- PASS: TestSVG/<!DOCTYPE_svg_SYSTEM_"foo.dtd">#01 (0.00s)
    --- PASS: TestSVG/<?xml_version="1.0"_?> (0.00s)
    --- PASS: TestSVG/<style>_<![CDATA[_x_]]>_</style> (0.00s)
    --- PASS: TestSVG/<style>_<![CDATA[_<<<<_]]>_</style> (0.00s)
    --- PASS: TestSVG/<style>_<![CDATA[_<<<<<_]]>_</style> (0.00s)
    --- PASS: TestSVG/<style/><![CDATA[_<<<<<_]]> (0.00s)
    --- PASS: TestSVG/<svg_version="1.0"></svg> (0.00s)
    --- PASS: TestSVG/<svg_version="1.1"_x="0"_y="0px"_width="100%"_height="100%"><path/></svg> (0.00s)
    --- PASS: TestSVG/<svg_width="auto"_height="auto"><path/></svg> (0.00s)
    --- PASS: TestSVG/<path_x="a">_</path> (0.00s)
    --- PASS: TestSVG/<path_x="">_</path> (0.00s)
    --- PASS: TestSVG/<path_x="_a_"/> (0.00s)
    --- PASS: TestSVG/<path_x="_a___b_"/> (0.00s)
    --- PASS: TestSVG/<path_x="5.0px"_y="0%"/> (0.00s)
    --- PASS: TestSVG/<svg_viewBox="5.0px_5px_240IN_px"><path/></svg> (0.00s)
    --- PASS: TestSVG/<svg_viewBox="5.0!5px"><path/></svg> (0.00s)
    --- PASS: TestSVG/<path_d="M_100_100_L_300_100_L_200_100_z"/> (0.00s)
    --- PASS: TestSVG/<path_d="M100_-100M200_300z"/> (0.00s)
    --- PASS: TestSVG/<path_d="M0.5_0.6_M_-100_0.5z"/> (0.00s)
    --- PASS: TestSVG/<path_d="M01.0_0.6_z"/> (0.00s)
    --- PASS: TestSVG/<path_d="M20_20l-10-10z"/> (0.00s)
    --- PASS: TestSVG/<?xml_version="1.0"_encoding="utf-8"?> (0.00s)
    --- PASS: TestSVG/<svg_viewbox="0_0_16_16"><path/></svg> (0.00s)
    --- PASS: TestSVG/<g></g> (0.00s)
    --- PASS: TestSVG/<g><path/></g> (0.00s)
    --- PASS: TestSVG/<g_id="a"><g><path/></g></g> (0.00s)
    --- PASS: TestSVG/<path_fill="#ffffff"/> (0.00s)
    --- PASS: TestSVG/<path_fill="#fff"/> (0.00s)
    --- PASS: TestSVG/<path_fill="white"/> (0.00s)
    --- PASS: TestSVG/<path_fill="#ff0000"/> (0.00s)
    --- PASS: TestSVG/<rect_x="5"_y="10"_rx="2"_ry="3"> (0.00s)
    --- PASS: TestSVG/<rect_x="5"_y="10"_height="40"/> (0.00s)
    --- PASS: TestSVG/<rect_x="5"_y="10"_width="30"_height="0%"/> (0.00s)
    --- PASS: TestSVG/<rect_x="5"_y="10"_width="30%"_height="100%"/> (0.00s)
    --- PASS: TestSVG/<svg_contentStyleType="text/json_;_charset=iso-8859-1"><style>{a_:_true}</style></svg> (0.00s)
    --- PASS: TestSVG/<metadata><dc:title_/></metadata> (0.00s)
    --- PASS: TestSVG/<metadata><dc:title_/> (0.00s)
    --- PASS: TestSVG/<foreignObject><foreignObject></foreignObject></foreignObject> (0.00s)
    --- PASS: TestSVG/<foreignObject> (0.00s)
    --- PASS: TestSVG/<foreignObject/>__text (0.00s)
    --- PASS: TestSVG/<foreignObject><foreignObject/></foreignObject>__text (0.00s)
    --- PASS: TestSVG/<!DOCTYPE_bla><?xml?><!--_comment_--><metadata/> (0.00s)
    --- PASS: TestSVG/<polygon_points="-0.1,"/> (0.00s)
    --- PASS: TestSVG/<path_stroke="url(#UPPERCASE)"/> (0.00s)
    --- PASS: TestSVG/<rect_height="10"/><path/> (0.00s)
    --- PASS: TestSVG/<rect_height="10"><path/></rect> (0.00s)
    --- PASS: TestSVG/<foreignObject><div></div></foreignObject> (0.00s)
    --- PASS: TestSVG/<0_d=09e9.6e-9e0 (0.00s)
    --- PASS: TestSVG/<line (0.00s)
=== RUN   TestSVGStyle
=== RUN   TestSVGStyle/<style>_a_>_b_{}_</style>
=== RUN   TestSVGStyle/<style>_<![CDATA[_@media_x_<_y_{}_]]>_</style>
=== RUN   TestSVGStyle/<style>_<![CDATA[_*_{_content:_'<<<<<';_}_]]>_</style>
=== RUN   TestSVGStyle/<style/><![CDATA[_*_{_content:_'<<<<<';_]]>
=== RUN   TestSVGStyle/<path_style="fill:_black;_stroke:_#ff0000;"/>
--- PASS: TestSVGStyle (0.00s)
    --- PASS: TestSVGStyle/<style>_a_>_b_{}_</style> (0.00s)
    --- PASS: TestSVGStyle/<style>_<![CDATA[_@media_x_<_y_{}_]]>_</style> (0.00s)
    --- PASS: TestSVGStyle/<style>_<![CDATA[_*_{_content:_'<<<<<';_}_]]>_</style> (0.00s)
    --- PASS: TestSVGStyle/<style/><![CDATA[_*_{_content:_'<<<<<';_]]> (0.00s)
    --- PASS: TestSVGStyle/<path_style="fill:_black;_stroke:_#ff0000;"/> (0.00s)
=== RUN   TestSVGPrecision
=== RUN   TestSVGPrecision/<svg_x="1.234"_y="0.001"_width="1.001"><path/></svg>
--- PASS: TestSVGPrecision (0.00s)
    --- PASS: TestSVGPrecision/<svg_x="1.234"_y="0.001"_width="1.001"><path/></svg> (0.00s)
=== RUN   TestReaderErrors
--- PASS: TestReaderErrors (0.00s)
=== RUN   TestWriterErrors
=== RUN   TestWriterErrors/<!DOCTYPE_svg_PUBLIC_"-//W3C//DTD_SVG_1.1//EN"_"foo.dtd"_[_<!ENTITY_x_"bar">_]>_[0]
=== RUN   TestWriterErrors/abc_[0]
=== RUN   TestWriterErrors/<style>abc</style>_[2]
=== RUN   TestWriterErrors/<![CDATA[_<<<<_]]>_[0]
=== RUN   TestWriterErrors/<![CDATA[_<<<<<_]]>_[0]
=== RUN   TestWriterErrors/<path_d="x"/>_[0_1_2_3_4_5]
=== RUN   TestWriterErrors/<path_d="x"/>_[0_1_2_3_4_5]#01
=== RUN   TestWriterErrors/<path_d="x"/>_[0_1_2_3_4_5]#02
=== RUN   TestWriterErrors/<path_d="x"/>_[0_1_2_3_4_5]#03
=== RUN   TestWriterErrors/<path_d="x"/>_[0_1_2_3_4_5]#04
=== RUN   TestWriterErrors/<path_d="x"/>_[0_1_2_3_4_5]#05
=== RUN   TestWriterErrors/<path></path>_[1]
=== RUN   TestWriterErrors/<svg>x</svg>_[1_3]
=== RUN   TestWriterErrors/<svg>x</svg>_[1_3]#01
=== RUN   TestWriterErrors/<svg>x</svg_>_[3]
--- PASS: TestWriterErrors (0.00s)
    --- PASS: TestWriterErrors/<!DOCTYPE_svg_PUBLIC_"-//W3C//DTD_SVG_1.1//EN"_"foo.dtd"_[_<!ENTITY_x_"bar">_]>_[0] (0.00s)
    --- PASS: TestWriterErrors/abc_[0] (0.00s)
    --- PASS: TestWriterErrors/<style>abc</style>_[2] (0.00s)
    --- PASS: TestWriterErrors/<![CDATA[_<<<<_]]>_[0] (0.00s)
    --- PASS: TestWriterErrors/<![CDATA[_<<<<<_]]>_[0] (0.00s)
    --- PASS: TestWriterErrors/<path_d="x"/>_[0_1_2_3_4_5] (0.00s)
    --- PASS: TestWriterErrors/<path_d="x"/>_[0_1_2_3_4_5]#01 (0.00s)
    --- PASS: TestWriterErrors/<path_d="x"/>_[0_1_2_3_4_5]#02 (0.00s)
    --- PASS: TestWriterErrors/<path_d="x"/>_[0_1_2_3_4_5]#03 (0.00s)
    --- PASS: TestWriterErrors/<path_d="x"/>_[0_1_2_3_4_5]#04 (0.00s)
    --- PASS: TestWriterErrors/<path_d="x"/>_[0_1_2_3_4_5]#05 (0.00s)
    --- PASS: TestWriterErrors/<path></path>_[1] (0.00s)
    --- PASS: TestWriterErrors/<svg>x</svg>_[1_3] (0.00s)
    --- PASS: TestWriterErrors/<svg>x</svg>_[1_3]#01 (0.00s)
    --- PASS: TestWriterErrors/<svg>x</svg_>_[3] (0.00s)
=== RUN   TestMinifyErrors
=== RUN   TestMinifyErrors/<style>abc</style>
=== RUN   TestMinifyErrors/<style><![CDATA[abc]]></style>
=== RUN   TestMinifyErrors/<path_style="abc"/>
--- PASS: TestMinifyErrors (0.00s)
    --- PASS: TestMinifyErrors/<style>abc</style> (0.00s)
    --- PASS: TestMinifyErrors/<style><![CDATA[abc]]></style> (0.00s)
    --- PASS: TestMinifyErrors/<path_style="abc"/> (0.00s)
PASS
ok  	github.com/tdewolff/minify/v2/svg	0.003s
=== RUN   TestBuffer
--- PASS: TestBuffer (0.00s)
=== RUN   TestXML
=== RUN   TestXML/<!--_comment_-->
=== RUN   TestXML/<A>x</A>
=== RUN   TestXML/<a><b>x</b></a>
=== RUN   TestXML/<a><b>x_y</b></a>
=== RUN   TestXML/<a>_<![CDATA[_a_]]>_</a>
=== RUN   TestXML/<a_>a</a_>
=== RUN   TestXML/<?xml__version="1.0"_?>
=== RUN   TestXML/<x></x>
=== RUN   TestXML/<x>_</x>
=== RUN   TestXML/<x_a="b"></x>
=== RUN   TestXML/<x_a=""></x>
=== RUN   TestXML/<x_a=a></x>
=== RUN   TestXML/<x_a="_a_____b_"/>
=== RUN   TestXML/<x_a="&apos;b&quot;"></x>
=== RUN   TestXML/<x_a="&quot;&quot;'"></x>
=== RUN   TestXML/<x_a="&amp;&lt;&gt;"></x>
=== RUN   TestXML/<x>&amp;&lt;&gt;</x>
=== RUN   TestXML/<x>&#38;&#038;&#60;</x>
=== RUN   TestXML/<!DOCTYPE_foo_SYSTEM_"Foo.dtd">
=== RUN   TestXML/text_<!--comment-->_text
=== RUN   TestXML/text_<!--comment-->_text#01
=== RUN   TestXML/<!doctype_html>
=== RUN   TestXML/<x>_<!--y-->_</x>
=== RUN   TestXML/<style>lala{color:red}</style>
=== RUN   TestXML/cats__and__dogs_
=== RUN   TestXML/</0
=== RUN   TestXML/<!DOCTYPE
=== RUN   TestXML/<![CDATA[
--- PASS: TestXML (0.00s)
    --- PASS: TestXML/<!--_comment_--> (0.00s)
    --- PASS: TestXML/<A>x</A> (0.00s)
    --- PASS: TestXML/<a><b>x</b></a> (0.00s)
    --- PASS: TestXML/<a><b>x_y</b></a> (0.00s)
    --- PASS: TestXML/<a>_<![CDATA[_a_]]>_</a> (0.00s)
    --- PASS: TestXML/<a_>a</a_> (0.00s)
    --- PASS: TestXML/<?xml__version="1.0"_?> (0.00s)
    --- PASS: TestXML/<x></x> (0.00s)
    --- PASS: TestXML/<x>_</x> (0.00s)
    --- PASS: TestXML/<x_a="b"></x> (0.00s)
    --- PASS: TestXML/<x_a=""></x> (0.00s)
    --- PASS: TestXML/<x_a=a></x> (0.00s)
    --- PASS: TestXML/<x_a="_a_____b_"/> (0.00s)
    --- PASS: TestXML/<x_a="&apos;b&quot;"></x> (0.00s)
    --- PASS: TestXML/<x_a="&quot;&quot;'"></x> (0.00s)
    --- PASS: TestXML/<x_a="&amp;&lt;&gt;"></x> (0.00s)
    --- PASS: TestXML/<x>&amp;&lt;&gt;</x> (0.00s)
    --- PASS: TestXML/<x>&#38;&#038;&#60;</x> (0.00s)
    --- PASS: TestXML/<!DOCTYPE_foo_SYSTEM_"Foo.dtd"> (0.00s)
    --- PASS: TestXML/text_<!--comment-->_text (0.00s)
    --- PASS: TestXML/text_<!--comment-->_text#01 (0.00s)
    --- PASS: TestXML/<!doctype_html> (0.00s)
    --- PASS: TestXML/<x>_<!--y-->_</x> (0.00s)
    --- PASS: TestXML/<style>lala{color:red}</style> (0.00s)
    --- PASS: TestXML/cats__and__dogs_ (0.00s)
    --- PASS: TestXML/</0 (0.00s)
    --- PASS: TestXML/<!DOCTYPE (0.00s)
    --- PASS: TestXML/<![CDATA[ (0.00s)
=== RUN   TestXMLKeepWhitespace
=== RUN   TestXMLKeepWhitespace/cats__and__dogs_
=== RUN   TestXMLKeepWhitespace/_<div>_<i>_test_</i>_<b>_test_</b>_</div>_
=== RUN   TestXMLKeepWhitespace/text_<!--comment-->_text
=== RUN   TestXMLKeepWhitespace/text_<!--comment-->text<!--comment-->_text
=== RUN   TestXMLKeepWhitespace/<x>_<!--y-->_</x>
=== RUN   TestXMLKeepWhitespace/<style>lala{color:red}</style>
=== RUN   TestXMLKeepWhitespace/<x>_<?xml?>_</x>
=== RUN   TestXMLKeepWhitespace/<x>_<![CDATA[_x_]]>_</x>
=== RUN   TestXMLKeepWhitespace/<x>_<![CDATA[_<<<<<_]]>_</x>
--- PASS: TestXMLKeepWhitespace (0.00s)
    --- PASS: TestXMLKeepWhitespace/cats__and__dogs_ (0.00s)
    --- PASS: TestXMLKeepWhitespace/_<div>_<i>_test_</i>_<b>_test_</b>_</div>_ (0.00s)
    --- PASS: TestXMLKeepWhitespace/text_<!--comment-->_text (0.00s)
    --- PASS: TestXMLKeepWhitespace/text_<!--comment-->text<!--comment-->_text (0.00s)
    --- PASS: TestXMLKeepWhitespace/<x>_<!--y-->_</x> (0.00s)
    --- PASS: TestXMLKeepWhitespace/<style>lala{color:red}</style> (0.00s)
    --- PASS: TestXMLKeepWhitespace/<x>_<?xml?>_</x> (0.00s)
    --- PASS: TestXMLKeepWhitespace/<x>_<![CDATA[_x_]]>_</x> (0.00s)
    --- PASS: TestXMLKeepWhitespace/<x>_<![CDATA[_<<<<<_]]>_</x> (0.00s)
=== RUN   TestReaderErrors
--- PASS: TestReaderErrors (0.00s)
=== RUN   TestWriterErrors
=== RUN   TestWriterErrors/<!DOCTYPE_foo>_[0]
=== RUN   TestWriterErrors/<?xml?>_[0_1]
=== RUN   TestWriterErrors/<?xml?>_[0_1]#01
=== RUN   TestWriterErrors/<a_x=y_z="val">_[0_1_2_3_4_8_9]
=== RUN   TestWriterErrors/<a_x=y_z="val">_[0_1_2_3_4_8_9]#01
=== RUN   TestWriterErrors/<a_x=y_z="val">_[0_1_2_3_4_8_9]#02
=== RUN   TestWriterErrors/<a_x=y_z="val">_[0_1_2_3_4_8_9]#03
=== RUN   TestWriterErrors/<a_x=y_z="val">_[0_1_2_3_4_8_9]#04
=== RUN   TestWriterErrors/<a_x=y_z="val">_[0_1_2_3_4_8_9]#05
=== RUN   TestWriterErrors/<a_x=y_z="val">_[0_1_2_3_4_8_9]#06
=== RUN   TestWriterErrors/<foo/>_[1]
=== RUN   TestWriterErrors/</foo>_[0]
=== RUN   TestWriterErrors/<foo></foo>_[1]
=== RUN   TestWriterErrors/<![CDATA[data<<<<<]]>_[0]
=== RUN   TestWriterErrors/text_[0]
--- PASS: TestWriterErrors (0.00s)
    --- PASS: TestWriterErrors/<!DOCTYPE_foo>_[0] (0.00s)
    --- PASS: TestWriterErrors/<?xml?>_[0_1] (0.00s)
    --- PASS: TestWriterErrors/<?xml?>_[0_1]#01 (0.00s)
    --- PASS: TestWriterErrors/<a_x=y_z="val">_[0_1_2_3_4_8_9] (0.00s)
    --- PASS: TestWriterErrors/<a_x=y_z="val">_[0_1_2_3_4_8_9]#01 (0.00s)
    --- PASS: TestWriterErrors/<a_x=y_z="val">_[0_1_2_3_4_8_9]#02 (0.00s)
    --- PASS: TestWriterErrors/<a_x=y_z="val">_[0_1_2_3_4_8_9]#03 (0.00s)
    --- PASS: TestWriterErrors/<a_x=y_z="val">_[0_1_2_3_4_8_9]#04 (0.00s)
    --- PASS: TestWriterErrors/<a_x=y_z="val">_[0_1_2_3_4_8_9]#05 (0.00s)
    --- PASS: TestWriterErrors/<a_x=y_z="val">_[0_1_2_3_4_8_9]#06 (0.00s)
    --- PASS: TestWriterErrors/<foo/>_[1] (0.00s)
    --- PASS: TestWriterErrors/</foo>_[0] (0.00s)
    --- PASS: TestWriterErrors/<foo></foo>_[1] (0.00s)
    --- PASS: TestWriterErrors/<![CDATA[data<<<<<]]>_[0] (0.00s)
    --- PASS: TestWriterErrors/text_[0] (0.00s)
PASS
ok  	github.com/tdewolff/minify/v2/xml	0.002s
```
###### Description of changes

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/169062
base-commit: 34b15bb8350943c1652082fe58dcc99884193a0d
