From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.bitbox02: 5.3.0 -> 6.0.0
Date: Sat, 19 Mar 2022 13:35:03 +0000
Message-ID: <162573.c1073011362@nixpkgs.nixlore.dev>
In-Reply-To: <162573@nixpkgs.nixlore.dev>
References: <162573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162573#issuecomment-1073011362
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires `python3Packages.hwi` to be updated to 2.1.0 (still on RC), so the package can be built successfully:
```
error: builder for '/nix/store/f6vj50a05d7a383l2s9yyhn2xh651xjw-python3.9-hwi-2.0.2.drv' failed with exit code 1;
       last 10 log lines:
       > /build/source/dist /build/source
       > Processing ./hwi-2.0.2-py3-none-any.whl
       > Requirement already satisfied: mnemonic<1,>=0 in /nix/store/wvkyxwdd82r9dkgw4mwz6glxzfkbs8z4-python3.9-mnemonic-0.20/lib/python3.9/site-packages (from hwi==2.0.2) (0.20)
       > Requirement already satisfied: ecdsa<1,>=0 in /nix/store/bwl8hs570r0jia0bnmqfn779k6h23c8s-python3.9-ecdsa-0.17.0/lib/python3.9/site-packages (from hwi==2.0.2) (0.17.0)
       > Requirement already satisfied: typing-extensions>=3.7 in /nix/store/7dlrj4c3cv1r9n7zhmillxikm25gd84j-python3.9-typing-extensions-4.0.1/lib/python3.9/site-packages (from hwi==2.0.2) (4.0.1)
       > Requirement already satisfied: hidapi<1,>=0 in /nix/store/768hd6az5if0q8bpmz07f7h6kwi5cjd1-python3.9-hidapi-0.11.0.post2/lib/python3.9/site-packages (from hwi==2.0.2) (0.11.0.post2)
       > Requirement already satisfied: libusb1>=1.7 in /nix/store/7yzy867j812a7p058m2cncbx0jd06nlk-python3.9-libusb1-3.0.0/lib/python3.9/site-packages (from hwi==2.0.2) (3.0.0)
       > Requirement already satisfied: pyaes<2.0,>=1.6 in /nix/store/snh4n8gfbmi6g23j5zak1jk696gvabd9-python3.9-pyaes-1.6.1/lib/python3.9/site-packages (from hwi==2.0.2) (1.6.1)
       > ERROR: Could not find a version that satisfies the requirement bitbox02<6.0.0,>=5.3.0 (from hwi) (from versions: none)
       > ERROR: No matching distribution found for bitbox02<6.0.0,>=5.3.0
       For full logs, run 'nix log /nix/store/f6vj50a05d7a383l2s9yyhn2xh651xjw-python3.9-hwi-2.0.2.drv'.
error: builder for '/nix/store/zc3cyqw09c5hvf7bhjh858rg071642am-python3.10-hwi-2.0.2.drv' failed with exit code 1;
       last 10 log lines:
       > /build/source/dist /build/source
       > Processing ./hwi-2.0.2-py3-none-any.whl
       > Requirement already satisfied: libusb1>=1.7 in /nix/store/drn67c971bv5yy3ihxg38z36a07rbbsn-python3.10-libusb1-3.0.0/lib/python3.10/site-packages (from hwi==2.0.2) (3.0.0)
       > Requirement already satisfied: mnemonic<1,>=0 in /nix/store/ginv1r2rgyxmzijiy4dxdwq4y8519qx1-python3.10-mnemonic-0.20/lib/python3.10/site-packages (from hwi==2.0.2) (0.20)
       > Requirement already satisfied: pyaes<2.0,>=1.6 in /nix/store/rkgmshc9mzr9n4v21b3mf1h5676hlylb-python3.10-pyaes-1.6.1/lib/python3.10/site-packages (from hwi==2.0.2) (1.6.1)
       > Requirement already satisfied: ecdsa<1,>=0 in /nix/store/dr08j1lhzpfniis0ws8xpiw71ylj66c6-python3.10-ecdsa-0.17.0/lib/python3.10/site-packages (from hwi==2.0.2) (0.17.0)
       > Requirement already satisfied: typing-extensions>=3.7 in /nix/store/9j7cpymmxrlca66kr4wyi0bsn1424p91-python3.10-typing-extensions-4.0.1/lib/python3.10/site-packages (from hwi==2.0.2) (4.0.1)
       > Requirement already satisfied: hidapi<1,>=0 in /nix/store/81iinx79k2w1lvrvk54nrkp0ps6zyykf-python3.10-hidapi-0.11.0.post2/lib/python3.10/site-packages (from hwi==2.0.2) (0.11.0.post2)
       > ERROR: Could not find a version that satisfies the requirement bitbox02<6.0.0,>=5.3.0 (from hwi) (from versions: none)
       > ERROR: No matching distribution found for bitbox02<6.0.0,>=5.3.0
       For full logs, run 'nix log /nix/store/zc3cyqw09c5hvf7bhjh858rg071642am-python3.10-hwi-2.0.2.drv'.
```
