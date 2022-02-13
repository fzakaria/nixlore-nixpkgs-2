From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: support onewire component
Date: Sun, 13 Feb 2022 21:51:02 +0000
Message-ID: <159906.c1038446630@nixpkgs.nixlore.dev>
In-Reply-To: <159906@nixpkgs.nixlore.dev>
References: <159906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159906#issuecomment-1038446630
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
=================================== FAILURES ===================================
____________________________ test_find_all_sensors _____________________________

temp_dir_path = '/build/570e3b80-832c-411a-bca9-3292a0bb366e'

    def test_find_all_sensors(temp_dir_path):
        os.mkdir(os.path.join(temp_dir_path, '28-000000654321'))
        os.mkdir(os.path.join(temp_dir_path, '28-000000987654'))

        p = Pi1Wire(base_path=temp_dir_path)
        r = p.find_all_sensors()
        assert len(r) == 2
>       assert r[0].mac_address == '28000000654321'
E       AssertionError: assert '28000000987654' == '28000000654321'
E         - 28000000654321
E         ?            ---
E         + 28000000987654
E         ?         +++

tests/test_finder.py:14: AssertionError
=========================== short test summary info ============================
FAILED tests/test_finder.py::test_find_all_sensors - AssertionError: assert '...
========================= 1 failed, 6 passed in 0.11s ==========================
builder for '/nix/store/shppw8nkwp2d8g7lakfljbxlr8scs31x-python3.10-pi1wire-0.2.0.drv' failed with exit code 1
````
