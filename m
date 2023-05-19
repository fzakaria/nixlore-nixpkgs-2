From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duckdb: 0.7.1 -> 0.8.0
Date: Fri, 19 May 2023 09:16:54 +0000
Message-ID: <232602.c1554282996@nixpkgs.nixlore.dev>
In-Reply-To: <232602@nixpkgs.nixlore.dev>
References: <232602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232602#issuecomment-1554282996
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing builds aren't able to get to their respective test suites because they all fail to install `google-cloud-testutils`:
```
python3.10-google-cloud-testutils>
error: builder for '/nix/store/b7fp9q0w3i9v0vsm99jbi3nz5zsg0vy8-python3.10-google-cloud-testutils-1.3.3.drv' failed with exit code 1;
       last 10 log lines:
       > Requirement already satisfied: packaging>=19.0 in /nix/store/8k1mhj9ikv3fq8nj5a47fw94rd9nh0kf-python3.10-packaging-23.0/lib/python3.10/site-packages (from google-cloud-testutils==1.3.3) (23.0)
       > Requirement already satisfied: cachetools<6.0,>=2.0.0 in /nix/store/k2ya1wwsmnps6pylycxwjzdvfs228wvh-python3.10-cachetools-5.3.0/lib/python3.10/site-packages (from google-auth>=0.4.0->google-cloud-testutils==1.3.3) (5.3.0)
       > Requirement already satisfied: pyasn1-modules>=0.2.1 in /nix/store/1hsdxwqp2vh0wanwwgdyn9ld4dpspc4m-python3.10-pyasn1-modules-0.3.0/lib/python3.10/site-packages (from google-auth>=0.4.0->google-cloud-testutils==1.3.3) (0.3.0)
       > Requirement already satisfied: rsa<5,>=3.1.4 in /nix/store/9rxgjyaj1njjrm305san7sccnl1ab4hf-python3.10-rsa-4.9/lib/python3.10/site-packages (from google-auth>=0.4.0->google-cloud-testutils==1.3.3) (4.9)
       > INFO: pip is looking at multiple versions of click to determine which version is compatible with other requirements. This could take a while.
       > INFO: pip is looking at multiple versions of <Python from Requires-Python> to determine which version is compatible with other requirements. This could take a while.
       > INFO: pip is looking at multiple versions of google-cloud-testutils to determine which version is compatible with other requirements. This could take a while.
       > ERROR: Could not find a version that satisfies the requirement urllib3<2.0 (from google-auth) (from versions: none)
       > ERROR: No matching distribution found for urllib3<2.0
       >
       For full logs, run 'nix log /nix/store/b7fp9q0w3i9v0vsm99jbi3nz5zsg0vy8-python3.10-google-cloud-testutils-1.3.3.drv'
```
