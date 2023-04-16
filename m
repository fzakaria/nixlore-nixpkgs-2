From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydruid: init at 0.6.5
Date: Sun, 16 Apr 2023 13:50:51 +0000
Message-ID: <226256.rc1167928871@nixpkgs.nixlore.dev>
In-Reply-To: <226256.rc1167926185@nixpkgs.nixlore.dev>
References: <226256@nixpkgs.nixlore.dev> <226256.rc1167926185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226256#discussion_r1167928871
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydruid/default.nix b/pkgs/development/python-modules/pydruid/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    sqlalchemy
> +    tornado
> +    pandas
> +    pycurl
> +  ];

Indeed.

In this case there are no skipped tests:

```
python3.10-pydruid> ============================= test session starts ==============================
python3.10-pydruid> platform linux -- Python 3.10.10, pytest-7.2.1, pluggy-1.0.0
python3.10-pydruid> rootdir: /build/source
python3.10-pydruid> collected 108 items
python3.10-pydruid> tests/test_async_client.py .....                                         [  4%]
python3.10-pydruid> tests/test_client.py .....                                               [  9%]
python3.10-pydruid> tests/test_query.py ........                                             [ 16%]
python3.10-pydruid> tests/db/test_cursor.py .......                                          [ 23%]
python3.10-pydruid> tests/db/test_druid_dialect.py ....                                      [ 26%]
python3.10-pydruid> tests/db/test_rows_from_chunks.py .....                                  [ 31%]
python3.10-pydruid> tests/utils/test_aggregators.py .....                                    [ 36%]
python3.10-pydruid> tests/utils/test_dimensions.py ..........................                [ 60%]
python3.10-pydruid> tests/utils/test_filters.py ............................                 [ 86%]
python3.10-pydruid> tests/utils/test_having.py .............                                 [ 98%]
python3.10-pydruid> tests/utils/test_query_utils.py ..                                       [100%]
python3.10-pydruid> ============================= 108 passed in 0.70s ==============================
```
