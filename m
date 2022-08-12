From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.pypdf2: 2.9.0 -> 2.10.0
Date: Fri, 12 Aug 2022 01:37:08 +0000
Message-ID: <186208.c1212648767@nixpkgs.nixlore.dev>
In-Reply-To: <186208@nixpkgs.nixlore.dev>
References: <186208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186208#issuecomment-1212648767
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on darwin intel, diffoscope was hanging in `tests/test_difference.py` and maigret failed
```
_____________________ test_self_check_db_negative_disabled _____________________

test_db = <maigret.sites.MaigretDatabase object at 0x108c53fa0>

    @pytest.mark.slow
    def test_self_check_db_negative_disabled(test_db):
        logger = Mock()

        test_db.sites[0].disabled = True
        assert test_db.sites[0].disabled is True

>       loop = asyncio.get_event_loop()
E       DeprecationWarning: There is no current event loop

tests/test_maigret.py:74: DeprecationWarning
```
At least the second one seems unrelated to this package.
