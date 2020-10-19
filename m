From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: pyxdg: 0.26 -> 0.27
Date: Mon, 19 Oct 2020 01:55:49 +0000
Message-ID: <101045.rc507342911@nixpkgs.nixlore.dev>
In-Reply-To: <101045.rc507325498@nixpkgs.nixlore.dev>
References: <101045@nixpkgs.nixlore.dev> <101045.rc507325498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101045#discussion_r507342911
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyxdg/default.nix b/pkgs/development/python-modules/pyxdg/default.nix
> @@ -6,24 +6,16 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "fe2928d3f532ed32b39c32a482b54136fe766d19936afc96c8f00645f9da1a06";
> +    sha256 = "19f5j5mxp7ff0vp33s32qbpdi65iiwha0bj641gl70pdwnm97gc0";
>    };
>  
>    # error: invalid command 'test'
>    doCheck = false;

```
Finished executing pythonRemoveTestsDir
running install tests
.........................................EF..FFEEEF.....
======================================================================
ERROR: test_by_name (test-mime.MimeTest)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/test/test-mime.py", line 135, in test_by_name
    self.check_mimetype(dot_c, 'text', 'x-csrc')
  File "/build/source/test/test-mime.py", line 14, in check_mimetype
    self.assertEqual(mimetype.media, media)
AttributeError: 'NoneType' object has no attribute 'media'

======================================================================
ERROR: test_get_type_by_contents (test-mime.MimeTest)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/test/test-mime.py", line 51, in test_get_type_by_contents
    self.check_mimetype(imgpng, 'image', 'png')
  File "/build/source/test/test-mime.py", line 14, in check_mimetype
    self.assertEqual(mimetype.media, media)
AttributeError: 'NoneType' object has no attribute 'media'

======================================================================
ERROR: test_get_type_by_data (test-mime.MimeTest)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/test/test-mime.py", line 37, in test_get_type_by_data
    self.check_mimetype(imgpng, 'image', 'png')
  File "/build/source/test/test-mime.py", line 14, in check_mimetype
    self.assertEqual(mimetype.media, media)
AttributeError: 'NoneType' object has no attribute 'media'

======================================================================
ERROR: test_get_type_by_name (test-mime.MimeTest)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/test/test-mime.py", line 33, in test_get_type_by_name
    self.check_mimetype(appzip, 'application', 'zip')
  File "/build/source/test/test-mime.py", line 14, in check_mimetype
    self.assertEqual(mimetype.media, media)
AttributeError: 'NoneType' object has no attribute 'media'

======================================================================
FAIL: test_canonical (test-mime.MimeTest)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/test/test-mime.py", line 146, in test_canonical
    self.check_mimetype(text_xml.canonical(), 'application', 'xml')
  File "/build/source/test/test-mime.py", line 14, in check_mimetype
    self.assertEqual(mimetype.media, media)
AssertionError: 'text' != 'application'
- text
+ application


======================================================================
FAIL: test_get_type (test-mime.MimeTest)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/test/test-mime.py", line 59, in test_get_type
    self.check_mimetype(imgpng, 'image', 'gif')
  File "/build/source/test/test-mime.py", line 14, in check_mimetype
    self.assertEqual(mimetype.media, media)
AssertionError: 'text' != 'image'
- text
+ image


======================================================================
FAIL: test_get_type2 (test-mime.MimeTest)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/test/test-mime.py", line 83, in test_get_type2
    self.check_mimetype(Mime.get_type2(example_file('test.gif')), 'image', 'gif')
  File "/build/source/test/test-mime.py", line 14, in check_mimetype
    self.assertEqual(mimetype.media, media)
AssertionError: 'application' != 'image'
- application
+ image


======================================================================
FAIL: test_inheritance (test-mime.MimeTest)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/build/source/test/test-mime.py", line 157, in test_inheritance
    self.assertEqual(text_python.inherits_from(), set([text_plain, app_executable]))
AssertionError: Items in the second set but not the first:
MIMEtype('text', 'plain')
MIMEtype('application', 'x-executable')

----------------------------------------------------------------------
Ran 56 tests in 3.407s
```
