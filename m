From: "software-artificer" <software-artificer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Systemd optional deps
Date: Tue, 28 Feb 2023 13:34:48 +0000
Message-ID: <217249.c1448189996@nixpkgs.nixlore.dev>
In-Reply-To: <217249@nixpkgs.nixlore.dev>
References: <217249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217249#issuecomment-1448189996
X-GitHub-Login: software-artificer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I've got a system running NixOS now, so I can run the tests, but I am having a problem building the test dependencies to be able to run the tests:
```
=================================== FAILURES ===================================
_________________________ TestLexers.testIPythonLexer __________________________

self = <IPython.lib.tests.test_lexers.TestLexers testMethod=testIPythonLexer>

    def testIPythonLexer(self):
        fragment = '!echo $HOME\n'
        tokens = [
            (Token.Operator, '!'),
        ]
        tokens.extend(self.bash_lexer.get_tokens(fragment[1:]))
>       self.assertEqual(tokens, list(self.lexer.get_tokens(fragment)))
E       AssertionError: Lists differ: [(Tok[78 chars] (Token.Name.Variable, '$HOME'), (Token.Text.Whitespace, '\n')] != [(Tok[78 chars] (Token.Name.Variable, '$HOME'), (Token.Text, '\n')]
E       
E       First differing element 4:
E       (Token.Text.Whitespace, '\n')
E       (Token.Text, '\n')
E       
E         [(Token.Operator, '!'),
E          (Token.Name.Builtin, 'echo'),
E          (Token.Text.Whitespace, ' '),
E          (Token.Name.Variable, '$HOME'),
E       -  (Token.Text.Whitespace, '\n')]
E       ?             -----------
E       
E       +  (Token.Text, '\n')]

IPython/lib/tests/test_lexers.py:25: AssertionError
```
Which seems to be a problem between [pygments 2.14.0 and ipython <8.8](https://groups.google.com/g/linux.debian.bugs.dist/c/g1egcKK8p3E).

How would one normally deal with this? Just disable the offending tests for now as they're completely unrelated to the change? Or do I just cherry-pick my change on top of the current stable channel (so I can use prebuilt dependencies) and test thing that way? Any ideas @flokli?
