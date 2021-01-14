From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox: fix running wayland firefox built with LTO and some miscellaneous improvements
Date: Thu, 14 Jan 2021 05:54:03 +0000
Message-ID: <106617.c759943950@nixpkgs.nixlore.dev>
In-Reply-To: <106617@nixpkgs.nixlore.dev>
References: <106617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106617#issuecomment-759943950
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested and working. I also ran some benchmarks:

# Without LTO

## Speedometer
```
Iteration 1	 35.97 runs/min
Iteration 2	 35.23 runs/min
Iteration 3	 34.02 runs/min
Iteration 4	 37.19 runs/min
Iteration 5	 36.18 runs/min
Iteration 6	 34.07 runs/min
Iteration 7	 35.89 runs/min
Iteration 8	 34.87 runs/min
Iteration 9	 35.49 runs/min
Iteration 10     36.10 runs/min
Arithmetic Mean:35.5 ± 0.71 (2.0%)
```

## MotionMark 1.1
```
114.71
```

## Size
```shell
$ du -L -sh /nix/store/fbswdb1w6ajxc5244c02pqz7n984v80i-firefox-84.0.2/
185M	/nix/store/fbswdb1w6ajxc5244c02pqz7n984v80i-firefox-84.0.2/
```

# With LTO

## Speedometer
```
Iteration 1	 37.22 runs/min
Iteration 2	 35.54 runs/min
Iteration 3	 35.88 runs/min
Iteration 4	 36.26 runs/min
Iteration 5	 34.95 runs/min
Iteration 6	 37.55 runs/min
Iteration 7	 34.65 runs/min
Iteration 8	 37.83 runs/min
Iteration 9	 34.46 runs/min
Iteration 10     37.44 runs/min
Arithmetic Mean:36.2 ± 0.91 (2.5%)
```
`~1.97%` mean improvement

## MotionMark 1.1
```
117.90
```
`~2.78%` improvement

## Size
```shell
$ du -L -sh /nix/store/siavzav33v0zrq1bny9m9qnl4m1xa1hc-firefox-84.0.2/
183M	/nix/store/siavzav33v0zrq1bny9m9qnl4m1xa1hc-firefox-84.0.2/
```
`~1.08%` improvement
