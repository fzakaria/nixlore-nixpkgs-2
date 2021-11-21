From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyahocorasick: fix build on Hydra (x86_64-darwin)
Date: Sun, 21 Nov 2021 14:15:54 +0000
Message-ID: <146838.c974825316@nixpkgs.nixlore.dev>
In-Reply-To: <146838@nixpkgs.nixlore.dev>
References: <146838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146838#issuecomment-974825316
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

scancode fails due to different test failure
```
self = <test_contenttype.TestContentTypeComplex testMethod=test_compiled_python_1>

    def test_compiled_python_1(self):
        test_dir = self.extract_test_zip('contenttype/compiled/python/compiled.zip')
        test_file = os.path.join(test_dir, 'command.pyc')
        assert get_filetype(test_file) == 'python 2.5 byte-compiled'
        assert not is_source(test_file)
        assert not is_text(test_file)
        expected_mime = (
            'application/octet-stream',
            # libmagic 5.39
            'text/x-bytecode.python',
        )
>       assert get_mimetype_file(test_file) in expected_mime
E       AssertionError: assert 'application/x-bytecode.python' in ('application/octet-stream', 'text/x-bytecode.python')
E        +  where 'application/x-bytecode.python' = get_mimetype_file('/build/scancode-tk-tests -8fulc2ky/hxbrwmkk/compiled.zip/command.pyc')

tests/test_contenttype.py:259: AssertionError
```
