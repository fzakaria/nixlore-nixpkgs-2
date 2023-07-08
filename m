From: "blargg" <blargg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tandoor-recipes: 1.4.9 -> 1.5.4
Date: Sat, 08 Jul 2023 23:49:48 +0000
Message-ID: <241579.c1627546727@nixpkgs.nixlore.dev>
In-Reply-To: <241579@nixpkgs.nixlore.dev>
References: <241579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241579#issuecomment-1627546727
X-GitHub-Login: blargg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the update, 1.5.4 gives a failure in testing. I didn't get that in 1.5.3 I'm going to poke around a bit more to see what's up.

`nix build .\#nixosTests.tandoor-recipes `

```
cookbook/tests/other/test_recipe_full_text_search.py::test_search_count[found_recipe1-timescooked]
  /nix/store/gy40p8nfs0dnjpbj6c01jk9rks2sc8i9-python3.10-Django-4.2.3/lib/python3.10/site-packages/django/db/models/fields/__init__.py:1535: RuntimeWarning: DateTimeField Recipe.created_at received a naive datetime (2018-09-09 00:00:00) while time zon>
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED cookbook/tests/other/test_recipe_full_text_search.py::test_search_date[found_recipe0-viewedon-result0] - assert 0 == 1
FAILED cookbook/tests/other/test_recipe_full_text_search.py::test_search_date[found_recipe1-cookedon-result1] - assert 0 == 1
FAILED cookbook/tests/other/test_recipe_full_text_search.py::test_search_date[found_recipe2-createdon-result2] - assert 11 == 12
FAILED cookbook/tests/other/test_recipe_full_text_search.py::test_search_date[found_recipe3-updatedon-result3] - assert 11 == 12
===== 4 failed, 738 passed, 24 skipped, 639 warnings in 181.12s (0:03:01) ======
```
