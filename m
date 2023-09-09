From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zxpy: init at 1.6.3
Date: Sat, 09 Sep 2023 03:04:08 +0000
Message-ID: <254119.c1712396309@nixpkgs.nixlore.dev>
In-Reply-To: <254119@nixpkgs.nixlore.dev>
References: <254119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254119#issuecomment-1712396309
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might need another patch for x86_64-darwin.

error log on x86_64-darwin
```
=================================== FAILURES ===================================
_____________________________ test_shell_injection _____________________________
    def test_shell_injection():
        """Test injecting commands or shell args like `$0` into shell strings."""
        file = "./tests/test_files/injection.py"
        output = subprocess.check_output(["zxpy", file, "--", "abc"]).decode()
>       assert output == (
            "True\n"  # uname -p worked as a string
            "127\n"  # uname -p inside f-string got quoted
        )
E       AssertionError: assert 'False\n127\n' == 'True\n127\n'
E         - True
E         + False
E           127
tests/zxpy_test.py:170: AssertionError
```
