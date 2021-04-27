From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.dask*: various improvements
Date: Tue, 27 Apr 2021 07:16:25 +0000
Message-ID: <120318.r645513746@nixpkgs.nixlore.dev>
In-Reply-To: <120318@nixpkgs.nixlore.dev>
References: <120318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120318#pullrequestreview-645513746
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not really related to your changes, but dask is failing due to attempting to fetch files over network

```
            if size is False:
>               raise FileNotFoundError(url)
E               FileNotFoundError: https://raw.githubusercontent.com/weierophinney/pastebin/master/public/js-src/dojox/data/tests/stores/patterns.csv
```

offending tests:
```
test_bag
test_read_csv
```

noticed the tests also have `@pytest.mark.network` might be able to do `pytest -m 'not network'` to filter them out, would probably be better longterm as well
