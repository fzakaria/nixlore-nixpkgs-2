From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.watchdog: 2.1.8 -> 2.1.9
Date: Wed, 06 Jul 2022 20:43:08 +0000
Message-ID: <177454.c1176712008@nixpkgs.nixlore.dev>
In-Reply-To: <177454@nixpkgs.nixlore.dev>
References: <177454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177454#issuecomment-1176712008
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we have a flaky test.
```
__________________________ test_create_wrong_encoding __________________________

    @pytest.mark.flaky(max_runs=5, min_passes=1, rerun_filter=rerun_filter)
    @pytest.mark.skipif(
        platform.is_darwin() or platform.is_windows(),
        reason="Windows and macOS enforce proper encoding"
    )
    def test_create_wrong_encoding():
        start_watching()
>       open(p('a_\udce4'), 'a').close()
E       OSError: [Errno 84] Invalid or incomplete multibyte or wide character: '/build/tmpc768c9rn/a_\udce4'
```
