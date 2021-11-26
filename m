From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [staging] python3Packages.sphinx: fails to build on staging
Date: Fri, 26 Nov 2021 23:06:38 +0000
Message-ID: <147547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147547
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be a recent regression. `staging-next` is fine, but my naive bisect was stuck on some other failure. Test fails as:
```
$ nix build -f. python3Packages.sphinx -L
...
python3.9-sphinx> tests/test_intl.py ...........................................FF....     [ 80%]
...
python3.9-sphinx> _________________ test_additional_targets_should_be_translated _________________
python3.9-sphinx> app = <SphinxTestApp buildername='html'>
python3.9-sphinx>     @sphinx_intl
python3.9-sphinx>     @pytest.mark.sphinx(
python3.9-sphinx>         'html',
python3.9-sphinx>         srcdir='test_additional_targets_should_be_translated',
python3.9-sphinx>         confoverrides={
python3.9-sphinx>             'language': 'xx', 'locale_dirs': ['.'],
python3.9-sphinx>             'gettext_compact': False,
python3.9-sphinx>             'gettext_additional_targets': [
python3.9-sphinx>                 'index',
python3.9-sphinx>                 'literal-block',
python3.9-sphinx>                 'doctest-block',
python3.9-sphinx>                 'raw',
python3.9-sphinx>                 'image',
python3.9-sphinx>             ],
python3.9-sphinx>         }
python3.9-sphinx>     )
python3.9-sphinx>     def test_additional_targets_should_be_translated(app):
python3.9-sphinx>         app.build()
python3.9-sphinx>         # [literalblock.txt]
python3.9-sphinx>         result = (app.outdir / 'literalblock.html').read_text()
python3.9-sphinx>         # title should be translated
python3.9-sphinx>         expected_expr = 'CODE-BLOCKS'
python3.9-sphinx>         assert_count(expected_expr, result, 2)
python3.9-sphinx>         # ruby code block should be translated and be highlighted
python3.9-sphinx>         expected_expr = """<span class="s1">&#39;RESULT&#39;</span>"""
python3.9-sphinx>         assert_count(expected_expr, result, 1)
python3.9-sphinx>         # C code block without lang should be translated and *ruby* highlighted
python3.9-sphinx>         expected_expr = """<span class="c1">#include &lt;STDLIB.H&gt;</span>"""
python3.9-sphinx>         assert_count(expected_expr, result, 1)
python3.9-sphinx>         # C code block with lang should be translated and be *C* highlighted
python3.9-sphinx>         expected_expr = ("""<span class="cp">#include</span> """
python3.9-sphinx>                          """<span class="cpf">&lt;STDIO.H&gt;</span>""")
python3.9-sphinx> >       assert_count(expected_expr, result, 1)
python3.9-sphinx> tests/test_intl.py:1143:
python3.9-sphinx> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.9-sphinx> expected_expr = '<span class="cp">#include</span> <span class="cpf">&lt;STDIO.H&gt;</span>'
python3.9-sphinx> result = '\n<!DOCTYPE html>\n\n<html lang="xx">\n  <head>\n    <meta charset="utf-8" />\n    <meta name="viewport" content="wid...="_sources/literalblock.txt"\n          rel="nofollow">Page source</a>\n    </div>\n\n    \n\n    \n  </body>\n</html>'
python3.9-sphinx> count = 1
python3.9-sphinx>     def assert_count(expected_expr, result, count):
python3.9-sphinx>         find_pair = (expected_expr, result)
python3.9-sphinx> >       assert len(re.findall(*find_pair)) == count, find_pair
python3.9-sphinx> E       AssertionError: ('<span class="cp">#include</span> <span class="cpf">&lt;STDIO.H&gt;</span>', '
python3.9-sphinx> E         <!DOCTYPE html>
python3.9-sphinx> E
python3.9-sphinx> E         <html lang="xx">
python3.9-sphinx> E         ..."_sources/literalblock.txt"
python3.9-sphinx> E                   rel="nofollow">Page source</a>
python3.9-sphinx> E             </div>
python3.9-sphinx> E
python3.9-sphinx> E
python3.9-sphinx> E
python3.9-sphinx> E
python3.9-sphinx> E           </body>
python3.9-sphinx> E         </html>')
python3.9-sphinx> E       assert 0 == 1
python3.9-sphinx> E        +  where 0 = len([])
python3.9-sphinx> E        +    where [] = <function findall at 0x7ffff73593a0>(*('<span class="cp">#include</span> <span class="cpf">&lt;STDIO.H&gt;</span>', '\n<!DOCTYPE html>\n\n<html lang="xx">\n..."_sources/literalblock.txt"\n          rel="nofollow">Page source</a>\n    </div>\n\n    \n\n    \n  </body>\n</html>'))
python3.9-sphinx> E        +      where <function findall at 0x7ffff73593a0> = re.findall
python3.9-sphinx> tests/test_intl.py:90: AssertionError
python3.9-sphinx> --------------------------- Captured stdout teardown ---------------------------
python3.9-sphinx> # language: xx
python3.9-sphinx> # locale_dirs: ['.']
python3.9-sphinx> # testroot: root
python3.9-sphinx> # builder: html
python3.9-sphinx> # srcdir: /build/pytest-of-nixbld/pytest-0/test_additional_targets_should_be_translated
python3.9-sphinx> # outdir: /build/pytest-of-nixbld/pytest-0/test_additional_targets_should_be_translated/_build/html
python3.9-sphinx> # status:
python3.9-sphinx> Running Sphinx v4.0.2
python3.9-sphinx> loading translations [xx]... done
python3.9-sphinx> building [mo]: targets for 27 po files that are out of date
python3.9-sphinx> writing output... [100%] xx/LC_MESSAGES/versionchange.mo
python3.9-sphinx> building [html]: targets for 28 source files that are out of date
python3.9-sphinx> updating environment: [new config] 28 added, 0 changed, 0 removed
python3.9-sphinx> reading sources... [100%] warnings
python3.9-sphinx> looking for now-outdated files... none found
python3.9-sphinx> pickling environment... done
python3.9-sphinx> checking consistency... done
python3.9-sphinx> preparing documents... done
python3.9-sphinx> writing output... [100%] warnings
python3.9-sphinx> generating indices... genindex done
python3.9-sphinx> writing additional pages... contents search done
python3.9-sphinx> copying images... [100%] i18n.png
python3.9-sphinx> copying static files... done
python3.9-sphinx> copying extra files... done
python3.9-sphinx> dumping search index in English (code: en)... done
python3.9-sphinx> dumping object inventory... done
python3.9-sphinx> build succeeded, 19 warnings.
python3.9-sphinx> The HTML pages are in ../pytest-of-nixbld/pytest-0/test_additional_targets_should_be_translated/_build/html.
python3.9-sphinx> # warning:
python3.9-sphinx> /build/pytest-of-nixbld/pytest-0/test_additional_targets_should_be_translated/glossary_terms_inconsistency.txt:6: WARNING: inconsistent term references in translated message. original: [':term:`Some term`', ':term:`Some other term`'], translated: [':term:`SOME NEW TERM`']
python3.9-sphinx> /build/pytest-of-nixbld/pytest-0/test_additional_targets_should_be_translated/label_target.txt:41: WARNING: Duplicate target name, cannot be used as a unique reference: "duplicated sub section".
python3.9-sphinx> /build/pytest-of-nixbld/pytest-0/test_additional_targets_should_be_translated/literalblock.txt:13: WARNING: Literal block expected; none found.
python3.9-sphinx> /build/pytest-of-nixbld/pytest-0/test_additional_targets_should_be_translated/refs.txt:16: WARNING: inconsistent references in translated message. original: ['`download Sphinx`_'], translated: ['`A3 DOWNLOAD SPHINX <download Sphinx_>`_', '`A3 DOWNLOAD SPHINX <download Sphinx_>`_']
python3.9-sphinx> /build/pytest-of-nixbld/pytest-0/test_additional_targets_should_be_translated/refs.txt:32: WARNING: inconsistent references in translated message. original: ['`Translation Tips`_'], translated: ['`X TIPS <Translation Tips_>`_', '`X TIPS <Translation Tips_>`_']
python3.9-sphinx> /build/pytest-of-nixbld/pytest-0/test_additional_targets_should_be_translated/refs.txt:34: WARNING: inconsistent references in translated message. original: ['`Translation Tips`_'], translated: ['`TRANS <X TIPS_>`_', '`LATION <X TIPS_>`_']
python3.9-sphinx> /build/pytest-of-nixbld/pytest-0/test_additional_targets_should_be_translated/refs_inconsistency.txt:6: WARNING: inconsistent footnote references in translated message. original: ['[#]_'], translated: []
python3.9-sphinx> /build/pytest-of-nixbld/pytest-0/test_additional_targets_should_be_translated/refs_inconsistency.txt:6: WARNING: inconsistent footnote references in translated message. original: ['[100]_'], translated: []
python3.9-sphinx> /build/pytest-of-nixbld/pytest-0/test_additional_targets_should_be_translated/refs_inconsistency.txt:7: WARNING: inconsistent references in translated message. original: ['reference_'], translated: ['reference_', 'reference_']
python3.9-sphinx> /build/pytest-of-nixbld/pytest-0/test_additional_targets_should_be_translated/refs_inconsistency.txt:8: WARNING: inconsistent references in translated message. original: [], translated: ['`I18N WITH REFS INCONSISTENCY`_']
python3.9-sphinx> /build/pytest-of-nixbld/pytest-0/test_additional_targets_should_be_translated/warnings.txt:4:<translated>:1: WARNING: Inline literal start-string without end-string.
python3.9-sphinx> /build/pytest-of-nixbld/pytest-0/test_additional_targets_should_be_translated/warnings.txt:4:<translated>:1: WARNING: Inline literal start-string without end-string.
python3.9-sphinx> /build/pytest-of-nixbld/pytest-0/test_additional_targets_should_be_translated/admonitions.txt: WARNING: document isn't included in any toctree
python3.9-sphinx> /build/pytest-of-nixbld/pytest-0/test_additional_targets_should_be_translated/label_target.txt: WARNING: document isn't included in any toctree
python3.9-sphinx> /build/pytest-of-nixbld/pytest-0/test_additional_targets_should_be_translated/refs_python_domain.txt: WARNING: document isn't included in any toctree
python3.9-sphinx> /build/pytest-of-nixbld/pytest-0/test_additional_targets_should_be_translated/rubric.txt: WARNING: document isn't included in any toctree
python3.9-sphinx> /build/pytest-of-nixbld/pytest-0/test_additional_targets_should_be_translated/toctree.txt: WARNING: document isn't included in any toctree
python3.9-sphinx> /build/pytest-of-nixbld/pytest-0/test_additional_targets_should_be_translated/refs_inconsistency.txt:11: WARNING: Citation [ref2] is not referenced.
python3.9-sphinx> /build/pytest-of-nixbld/pytest-0/test_additional_targets_should_be_translated/refs_inconsistency.txt:6: WARNING: citation not found: ref3
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python3Packages.sphinx
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147547
