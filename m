From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] online-judge-tools: init at 11.5.1
Date: Tue, 16 Nov 2021 17:28:36 +0000
Message-ID: <146267.rc750506574@nixpkgs.nixlore.dev>
In-Reply-To: <146267.rc750460766@nixpkgs.nixlore.dev>
References: <146267@nixpkgs.nixlore.dev> <146267.rc750460766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146267#discussion_r750506574
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/online-judge-tools/default.nix b/pkgs/tools/misc/online-judge-tools/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    makeWrapperArgs=(
> +      --prefix PATH : ${lib.makeBinPath [ git ]}
> +      --prefix PYTHONPATH : ${
> +        with python3Packages;
> +        python3Packages.makePythonPath [ colorlog jinja2 markdown toml ]
> +      }
> +    )
> +  '';

@jonringer 
It seems `propagatedBuildInputs` are appended to `sys.path` by `site.addsitedir`.

```python
import sys;import site;import functools;sys.argv[0] = '/nix/store/2hwcphm0fbsia17frii22nac3z6cj1s3-online-judge-tools-11.5.1/bin/oj';functools.reduce(lambda k, p: site.addsitedir(p, k), ['/nix/store/2hwcphm0fbsia17frii22nac3z6cj1s3-online-judge-tools-11.5.1/lib/python3.9/site-packages','/nix/store/wark7kwccm3kn06h5xwhhvv5rcg8331i-python3.9-colorama-0.4.4/lib/python3.9/site-packages','/nix/store/wvncjga0w2hvsnszwa7j16p57wdkgh0y-python3.9-colorlog-6.5.0/lib/python3.9/site-packages','/nix/store/jpdalbpwrqp3gsn1cnjzivmsr390s982-python3.9-Jinja2-3.0.2/lib/python3.9/site-packages','/nix/store/z84rmnhy1grx4jls23n5aay25rp29aad-python3.9-Babel-2.9.1/lib/python3.9/site-packages','/nix/store/rj4cwhhkr8hm2w1xxw26b5kmka9541hn-python3.9-pytz-2021.3/lib/python3.9/site-packages','/nix/store/hfvwfl2pvlj5x2dm85vgfgmkll627dgd-python3.9-markupsafe-2.0.1/lib/python3.9/site-packages','/nix/store/qsqgwd1y8m47vlch7qw6qpx90zwg90ql-python3.9-Markdown-3.3.4/lib/python3.9/site-packages','/nix/store/vsz2g3a9hvbax771kicngc7yqc0pcppw-python3.9-online-judge-api-client-10.10.0/lib/python3.9/site-packages','/nix/store/0fijgd5j5g6l4gxkdlmpbs8dq1s8lg3f-python3.9-appdirs-1.4.4/lib/python3.9/site-packages','/nix/store/r3fh82iy0ialr2rivl86c6hw6ppah4gn-python3.9-beautifulsoup4-4.10.0/lib/python3.9/site-packages','/nix/store/arhdy6kri2yrb22w2an6lf0f59zhcn70-python3.9-html5lib-1.1/lib/python3.9/site-packages','/nix/store/7ixnxb28f4sg2c08a1pnp3yxdb0h48cs-python3.9-six-1.16.0/lib/python3.9/site-packages','/nix/store/bwyfa04hx5rm9k01vg13iizhs2gzdbnq-python3.9-webencodings-0.5.1/lib/python3.9/site-packages','/nix/store/2xwdhgbr58zx3b394acj4wa82bxv2v1y-python3.9-lxml-4.6.3/lib/python3.9/site-packages','/nix/store/dgnzpgfnkm78kv24r4r02ylk4lzjpbsa-python3.9-soupsieve-2.2.1/lib/python3.9/site-packages','/nix/store/jy7nn3w05g60ns5vrlw3ywjnkd5vpyx1-python3.9-jsonschema-3.2.0/lib/python3.9/site-packages','/nix/store/n8bc0fxv5sp10s9xrpr210dzj5pv5x7i-python3.9-attrs-21.2.0/lib/python3.9/site-packages','/nix/store/j192qx3qyr5w8050qq9s4p001k7d6w52-python3.9-importlib-metadata-4.8.1/lib/python3.9/site-packages','/nix/store/2vhiiavpj8d98x9ja3c80ra985wpx6g6-python3.9-toml-0.10.2/lib/python3.9/site-packages','/nix/store/kwkj2bk4zd08sd7j5qrhkxfkjk4cif45-python3.9-zipp-3.6.0/lib/python3.9/site-packages','/nix/store/lscg5l570grdka03jymahqhgcdnp0c35-python3.9-more-itertools-8.10.0/lib/python3.9/site-packages','/nix/store/b7w6b69hgcxfmhsm4hq9xwygbym0hc37-python3.9-pyrsistent-0.18.0/lib/python3.9/site-packages','/nix/store/wnd6rnxc2hqsam2r280xv4yy1bygd08n-python3.9-requests-2.26.0/lib/python3.9/site-packages','/nix/store/q6zv2g1pyjfzxphgsvr0qbm2xbfvx7jq-python3.9-certifi-2021.10.08/lib/python3.9/site-packages','/nix/store/bx6dm7hzd6dnbaifj0ydhiwxfqf90125-python3.9-idna-3.2/lib/python3.9/site-packages','/nix/store/lg6hps3px9isdhcm5jhv4x3c3xwpz3i7-python3.9-urllib3-1.26.7/lib/python3.9/site-packages','/nix/store/c8izknabvsnbrmqahmpd5pgdm0wz1pdy-python3.9-brotli-1.0.9/lib/python3.9/site-packages','/nix/store/z262iy04g0lj2g4w5gqks3i7n4dm28fc-python3.9-pysocks-1.7.1/lib/python3.9/site-packages','/nix/store/ichac696i1qr8dxvmhipnxp1af4cdfgi-python3.9-chardet-4.0.0/lib/python3.9/site-packages','/nix/store/kzb17mnvgci0mhs3pa8hdga67f8nmqxj-python3.9-brotlicffi-1.0.9.2/lib/python3.9/site-packages','/nix/store/4flpmcvw0p795bx1s9lnam7kyl7qhviv-python3.9-pycparser-2.20/lib/python3.9/site-packages','/nix/store/wf8vlq8gibp76vp816yw0fxjlc5ldphs-python3.9-cffi-1.14.6/lib/python3.9/site-packages','/nix/store/hmci2h8g3rydi7qrc9h2nmyvw9kff8l9-python3.9-charset-normalizer-2.0.5/lib/python3.9/site-packages'], site._init_pathinfo());
```

But `sys.path` is not exported to a subprocess, so I think we need another fix for this.
