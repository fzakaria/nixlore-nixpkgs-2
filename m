From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.barcodenumber: init at 0.5.0
Date: Sat, 22 Jul 2023 06:22:52 +0000
Message-ID: <242577.c1646502383@nixpkgs.nixlore.dev>
In-Reply-To: <242577@nixpkgs.nixlore.dev>
References: <242577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242577#issuecomment-1646502383
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should at least try to contact [zikzak@zikzakmedia.com](mailto:zikzak@zikzakmedia.com) and ask them to publish the sources for 0.5.0 somewhere

:heavy_check_mark: done - EDIT: no luck:
```
550 5.1.1 The email account that you tried to reach does not exist. Please try double-checking the recipient's email address for typos or unnecessary spaces. Learn more at https://support.google.com/mail/?p=NoSuchUser h13-20020a81b64d000000b00583b26680fdsi426689ywk.574 - 
```
I think `0.2.1` s [actually a mistake](https://github.com/frappe/erpnext/blob/e6abe1b77f17f7c322b1904a48dbe358c8163720/pyproject.toml#L14) for my use case -- let me double check again.

EDIT:

I chaged the verison to `0.5.0` in [force-push](https://github.com/NixOS/nixpkgs/compare/af331302bfa396a9fc0a387522b4aba0f896b535..12d03eed2a43cf2e19ce85b58bba4b4b60490e94). As it's a wheel we can't run tests, but tests are sparse anyways:

Tests
```python
#This file is part of barcodenumber. The COPYRIGHT file at the top level of
#this repository contains the full copyright notices and license terms.
'''
Unit test for barcodenumber
'''

import unittest
import barcodenumber

CODES = [
    ('ean13', '9788478290222', True),
    ('ean13', '9788478290221', False),
    ('gs1_datamatrix', '010123456789012815051231', True),
    ('gs1_datamatrix', '01012345678901', False),
    ]

class BarcodeNumberTest(unittest.TestCase):
    '''
    Test Case for barcodenumber
    '''

    def test_codes_numbers(self):
        '''
        Test Bank codes
        '''
        for code, number, result in CODES:
            if result:
                test = self.assertTrue
            else:
                test = self.assertFalse
            test(barcodenumber.check_code(code, number))

if __name__ == '__main__':
    unittest.main()
```
Diff 0.2.1 -> 0.5.0
```diff
diff --git a/barcodenumber-0.2.1/barcodenumber/__init__.py b/barcodenumber-0.5.0-py3-none-any/barcodenumber/__init__.py
old mode 100755
new mode 100644
index 5e08a1c..be823f3
--- a/barcodenumber-0.2.1/barcodenumber/__init__.py
+++ b/barcodenumber-0.5.0-py3-none-any/barcodenumber/__init__.py
@@ -1,74 +1,57 @@
-#This file is part of barcodenumber. The COPYRIGHT file at the top level of
-#this repository contains the full copyright notices and license terms.
+# This file is part of barcodenumber. The COPYRIGHT file at the top level of
+# this repository contains the full copyright notices and license terms.
 '''
-Check the barcodes
+Check and decode the barcodes
 '''
-import math
+from stdnum import ean, isbn
+import re
+from . import gs1datamatrix
+
+__version__ = '0.5.0'
 
-__version__ = '0.2.1'
 
 def barcodes():
     '''
     Return the list of barcodes that have check function
     '''
     res = [x.replace('check_code_', '').upper() for x in globals()
-            if x.startswith('check_code_')]
+        if x.startswith('check_code_')]
     res.sort()
     return res
 
+
 def is_pair(x):
-    return not x%2
+    return not x % 2
+
 
 def check_code_code39(number):
     '''
     Check code39 code.
     '''
-    return True
+    matches = re.findall(r"[A-Z\d*\s\-\$%\./\+]", number)
+    return len(number) == len(matches)
+
 
 def check_code_ean(number):
     '''
     Check ean code.
     '''
-    return True
+    return ean.is_valid(number) and len(number) == 12
+
 
 def check_code_ean13(number):
     '''
     Check ean13 code.
     '''
-    if not number:
-        return True
-    if len(number) != 13:
-        return False
-    try:
-        int(number)
-    except:
-        return False
-    oddsum = 0
-    evensum = 0
-    total = 0
-    eanvalue = number
-    reversevalue = eanvalue[::-1]
-    finalean = reversevalue[1:]
-
-    for i in range(len(finalean)):
-        if is_pair(i):
-            oddsum += int(finalean[i])
-        else:
-            evensum += int(finalean[i])
-    total=(oddsum * 3) + evensum
-
-    check = int(10 - math.ceil(total % 10.0)) %10
-
-    if check != int(number[-1]):
-        return False
-    return True
+    return ean.is_valid(number) and len(number) == 13
 
 
 def check_code_ean8(number):
     '''
     Check ean8 code.
     '''
-    return True
+    return ean.is_valid(number) and len(number) == 8
+
 
 def check_code_gs1(number):
     '''
@@ -76,33 +59,41 @@ def check_code_gs1(number):
     '''
     return True
 
+
 def check_code_gtin(number):
     '''
     Check gtin code.
     '''
-    return True
+    return ean.is_valid(number) and len(number) == 13
+
+
+def check_code_gtin14(number):
+    '''
+    Check gtin14 code.
+    '''
+    return ean.is_valid(number) and len(number) == 14
+
 
 def check_code_isbn(number):
     '''
     Check isbn code.
     '''
-    return True
+    return isbn.is_valid(number)
+
 
 def check_code_isbn10(number):
     '''
     Check isbn10 code.
     '''
-    if len(number) != 10:
-        return False
-    return True
+    return isbn.isbn_type(number) == 'ISBN10'
+
 
 def check_code_isbn13(number):
     '''
     Check isbn13 code.
     '''
-    if len(number) != 13:
-        return False
-    return True
+    return isbn.isbn_type(number) == 'ISBN13'
+
 
 def check_code_issn(number):
     '''
@@ -110,23 +101,27 @@ def check_code_issn(number):
     '''
     return True
 
+
 def check_code_jan(number):
     '''
     Check jan code.
     '''
     return True
 
+
 def check_code_pzn(number):
     '''
     Check pzn code.
     '''
     return True
 
+
 def check_code_upc(number):
     '''
     Check upc code.
     '''
-    return True
+    return ean.is_valid(number) and len(number) == 12
+
 
 def check_code_upca(number):
     '''
@@ -134,6 +129,18 @@ def check_code_upca(number):
     '''
     return True
 
+
+def check_code_gs1_datamatrix(number):
+    '''
+    Check GS1 datamatrix
+    '''
+    gtin = gs1datamatrix.ProductCode.extract(number)
+    # GTIN14 will never start with a zero.
+    gtin_is_valid = ((check_code_gtin14(gtin)
+            or check_code_gtin(gtin.lstrip('0'))) if gtin else False)
+    return True if gtin_is_valid else False
+
+
 def check_code(code, number):
     '''
     Check barcode
@@ -143,3 +150,39 @@ def check_code(code, number):
     except KeyError:
         return False
     return checker(number)
+
+
+def decode_code_gs1_datamatrix(number):
+    result = {}
+    gtin = gs1datamatrix.ProductCode.extract(number)
+    if gtin:
+        result['product_code'] = gtin
+        _, unparsed_code = number.split(gtin, 1)
+        expiration_date = gs1datamatrix.ExpirationDate.extract(
+            unparsed_code)
+        result['expiration_date'] = expiration_date
+        _, unparsed_code = unparsed_code.split(expiration_date, 1)
+        lot = gs1datamatrix.Lot.extract(unparsed_code)
+        result['lot'] = lot
+        _, unparsed_code = unparsed_code.split(lot, 1)
+        # remove separators from variable elements
+        unparsed_code = unparsed_code.replace(
+            gs1datamatrix.SEPARATOR, '', 1).replace(
+            gs1datamatrix.HUMAN_SEPARATOR, '', 1)
+        serial_number = gs1datamatrix.SerialNumber.extract(unparsed_code)
+        result['serial_number'] = serial_number
+
+    return result
+
+
+def decode_code(code, number):
+    '''
+    Decode Barcode
+    '''
+    if not check_code(code, number):
+        return {}
+    try:
+        decoder = globals()['decode_code_%s' % code.lower()]
+    except KeyError:
+        return False
+    return decoder(number)
diff --git a/barcodenumber-0.5.0-py3-none-any/barcodenumber/gs1datamatrix.py b/barcodenumber-0.5.0-py3-none-any/barcodenumber/gs1datamatrix.py
new file mode 100644
index 0000000..7540167
--- /dev/null
+++ b/barcodenumber-0.5.0-py3-none-any/barcodenumber/gs1datamatrix.py
@@ -0,0 +1,60 @@
+# -*- encoding:utf-8 -*-
+# This file is part of barcodenumber. The COPYRIGHT file at the top level of
+# this repository contains the full copyright notices and license terms.
+
+
+__all__ = ['ProductCode', 'ExpirationDate', 'Lot', 'SerialNumber']
+
+SEPARATOR = '\x1d'
+HUMAN_SEPARATOR = '\xc7'
+
+
+class Element(object):
+    _ai = None
+    _type = None
+    _lenght = None
+
+    @classmethod
+    def extract(cls, item):
+
+        def reverse_replace(s, old, new, count):
+            return (s[::-1].replace(old[::-1], new[::-1], count))[::-1]
+
+        # if 'ai' isn't at the beginning of the word then return
+        if item.find(cls._ai):
+            return
+        _, remainder = item.split(cls._ai, 1)
+        element = remainder[:cls._lenght]
+        if cls._type == 'variable':
+            if HUMAN_SEPARATOR in element and SEPARATOR not in element:
+                if not (element[-1] == HUMAN_SEPARATOR
+                        and element.count(HUMAN_SEPARATOR) == 1):
+                    element = reverse_replace(element, HUMAN_SEPARATOR,
+                        SEPARATOR, 1)
+            if SEPARATOR in element:
+                element, _ = element.split(SEPARATOR, 1)
+        return element
+
+
+class ProductCode(Element):
+    _ai = '01'
+    _type = 'fixed'
+    _lenght = 14
+
+
+class ExpirationDate(Element):
+    _ai = '17'
+    _type = 'fixed'
+    _lenght = 6
+
+
+class Lot(Element):
+    _ai = '10'
+    _type = 'variable'
+    _lenght = 20
+
+
+class SerialNumber(Element):
+    _ai = '21'
+    _type = 'variable'
+    _lenght = 20
diff --git a/barcodenumber-0.2.1/barcodenumber/tests.py b/barcodenumber-0.5.0-py3-none-any/barcodenumber/tests.py
old mode 100755
new mode 100644
index 2c42447..cb34acb
--- a/barcodenumber-0.2.1/barcodenumber/tests.py
+++ b/barcodenumber-0.5.0-py3-none-any/barcodenumber/tests.py
@@ -10,6 +10,8 @@ import barcodenumber
 CODES = [
     ('ean13', '9788478290222', True),
     ('ean13', '9788478290221', False),
+    ('gs1_datamatrix', '010123456789012815051231', True),
+    ('gs1_datamatrix', '01012345678901', False),
     ]
 
 class BarcodeNumberTest(unittest.TestCase):
@@ -23,16 +25,10 @@ class BarcodeNumberTest(unittest.TestCase):
         '''
         for code, number, result in CODES:
             if result:
-                test = self.assert_
+                test = self.assertTrue
             else:
                 test = self.assertFalse
             test(barcodenumber.check_code(code, number))
 
-    def test_codes(self):
-        '''
-        Test codes
-        '''
-        self.assertEqual(barcodenumber.barcodes(), ['ean13'])
-
 if __name__ == '__main__':
     unittest.main()

```
