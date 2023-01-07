From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python-updates - major updates - 2022-12-29
Date: Sat, 07 Jan 2023 19:42:22 +0000
Message-ID: <208232.c1374588228@nixpkgs.nixlore.dev>
In-Reply-To: <208232@nixpkgs.nixlore.dev>
References: <208232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208232#issuecomment-1374588228
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 7bd043148707030431c72d55d6839b73d210e4ba `python3Packages.sphinx: 5.1.1 -> 5.3.0` broke `python3Packages.breathe` package in `staging` and `staging-next`:
```
$ nix build --no-link -f. -L python3Packages.breathe
...
python3.10-breathe> =================================== FAILURES ===================================
python3.10-breathe> _______________________________ test_render_func _______________________________
python3.10-breathe> app = <SphinxTestApp buildername='html'>
python3.10-breathe>     def test_render_func(app):
python3.10-breathe>         member_def = WrappedMemberDef(
python3.10-breathe>             kind="function",
python3.10-breathe>             definition="void foo",
python3.10-breathe>             type_="void",
python3.10-breathe>             name="foo",
python3.10-breathe>             argsstring="(int)",
python3.10-breathe>             virt="non-virtual",
python3.10-breathe>             param=[
python3.10-breathe>                 WrappedParam(type_=WrappedLinkedText(content_=[WrappedMixedContainer(value="int")]))
python3.10-breathe>             ],
python3.10-breathe>         )
python3.10-breathe> >       signature = find_node(render(app, member_def), "desc_signature")
python3.10-breathe> tests/test_renderer.py:321:
python3.10-breathe> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.10-breathe> tests/test_renderer.py:306: in render
python3.10-breathe>     return renderer.render(member_def)
python3.10-breathe> breathe/renderer/sphinxrenderer.py:2602: in render
python3.10-breathe>     result = method(self, node)
python3.10-breathe> breathe/renderer/sphinxrenderer.py:2489: in dispatch_memberdef
python3.10-breathe>     return self.visit_function(node)
python3.10-breathe> breathe/renderer/sphinxrenderer.py:1981: in visit_function
python3.10-breathe>     nodes = self.handle_declaration(node, declaration)
python3.10-breathe> breathe/renderer/sphinxrenderer.py:667: in handle_declaration
python3.10-breathe>     nodes_ = self.run_directive(obj_type, declaration, content_callback, options)
python3.10-breathe> breathe/renderer/sphinxrenderer.py:619: in run_directive
python3.10-breathe>     nodes = directive.run()
python3.10-breathe> /nix/store/f65njnrbnha44fwhgxz2s5s9a3hrprwz-python3.10-sphinx-5.3.0/lib/python3.10/site-packages/sphinx/domains/cpp.py:7345: in run
python3.10-breathe>     return super().run()
python3.10-breathe> /nix/store/f65njnrbnha44fwhgxz2s5s9a3hrprwz-python3.10-sphinx-5.3.0/lib/python3.10/site-packages/sphinx/directives/__init__.py:263: in run
python3.10-breathe>     nested_parse_with_titles(self.state, self.content, contentnode)
python3.10-breathe> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
python3.10-breathe> state = <test_renderer.MockState object at 0x7ffff482c670>, content = None
python3.10-breathe> node = <desc_content: >
python3.10-breathe>     def nested_parse_with_titles(state: Any, content: StringList, node: Node) -> str:
python3.10-breathe>         """Version of state.nested_parse() that allows titles and does not require
python3.10-breathe>         titles to have the same decoration as the calling document.
python3.10-breathe>
python3.10-breathe>         This is useful when the parsed content comes from a completely different
python3.10-breathe>         context, such as docstrings.
python3.10-breathe>         """
python3.10-breathe>         # hack around title style bookkeeping
python3.10-breathe> >       surrounding_title_styles = state.memo.title_styles
python3.10-breathe> E       AttributeError: 'MockState' object has no attribute 'memo'
python3.10-breathe> /nix/store/f65njnrbnha44fwhgxz2s5s9a3hrprwz-python3.10-sphinx-5.3.0/lib/python3.10/site-packages/sphinx/util/nodes.py:335: AttributeError
...
python3.10-breathe> =========================== short test summary info ============================
python3.10-breathe> FAILED tests/test_renderer.py::test_render_func - AttributeError: 'MockState' object has no attribute 'memo'
python3.10-breathe> FAILED tests/test_renderer.py::test_render_typedef - AttributeError: 'MockState' object has no attribute 'memo'
python3.10-breathe> FAILED tests/test_renderer.py::test_render_c_typedef - AttributeError: 'MockState' object has no attribute 'memo'
python3.10-breathe> FAILED tests/test_renderer.py::test_render_c_function_typedef - AttributeError: 'MockState' object has no attribute 'memo'
python3.10-breathe> FAILED tests/test_renderer.py::test_render_using_alias - AttributeError: 'MockState' object has no attribute 'memo'
python3.10-breathe> FAILED tests/test_renderer.py::test_render_const_func - AttributeError: 'MockState' object has no attribute 'memo'
python3.10-breathe> FAILED tests/test_renderer.py::test_render_lvalue_func - AttributeError: 'MockState' object has no attribute 'memo'
python3.10-breathe> FAILED tests/test_renderer.py::test_render_rvalue_func - AttributeError: 'MockState' object has no attribute 'memo'
python3.10-breathe> FAILED tests/test_renderer.py::test_render_const_lvalue_func - AttributeError: 'MockState' object has no attribute 'memo'
python3.10-breathe> FAILED tests/test_renderer.py::test_render_const_rvalue_func - AttributeError: 'MockState' object has no attribute 'memo'
python3.10-breathe> FAILED tests/test_renderer.py::test_render_variable_initializer - AttributeError: 'MockState' object has no attribute 'memo'
python3.10-breathe> FAILED tests/test_renderer.py::test_render_define_initializer - AttributeError: 'MockState' object has no attribute 'memo'
python3.10-breathe> FAILED tests/test_renderer.py::test_render_define_no_initializer - AttributeError: 'MockState' object has no attribute 'memo'
python3.10-breathe> ================= 13 failed, 8 passed, 1173 warnings in 11.51s =================
```
