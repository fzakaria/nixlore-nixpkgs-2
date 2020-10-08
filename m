From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox: add ltoSupport and enable it by default
Date: Thu, 08 Oct 2020 14:34:26 +0000
Message-ID: <99922.c705613008@nixpkgs.nixlore.dev>
In-Reply-To: <99922@nixpkgs.nixlore.dev>
References: <99922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99922#issuecomment-705613008
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the Speedometer 2.0 on an Intel Core 2 Duo CPU T7250 @ 2.00GHz.

Benchmark output

firefox-original:
```
Iteration 1	22.64 runs/min
Iteration 2	22.29 runs/min
Iteration 3	22.03 runs/min
Iteration 4	22.31 runs/min
Iteration 5	21.76 runs/min
Iteration 6	22.39 runs/min
Iteration 7	22.60 runs/min
Iteration 8	21.51 runs/min
Iteration 9	21.95 runs/min
Iteration 10	22.28 runs/min
Arithmetic Mean: 22.2 ± 0.26 (1.2%)
```
firefox-lto:
```
Iteration 1	25.67 runs/min
Iteration 2	24.89 runs/min
Iteration 3	24.43 runs/min
Iteration 4	24.37 runs/min
Iteration 5	24.12 runs/min
Iteration 6	24.53 runs/min
Iteration 7	24.81 runs/min
Iteration 8	22.44 runs/min
Iteration 9	23.76 runs/min
Iteration 10	23.67 runs/min
Arithmetic Mean: 24.3 ± 0.62 (2.5%)
```
firefox-bin:
```
Iteration 1	26.70 runs/min
Iteration 2	27.38 runs/min
Iteration 3	26.27 runs/min
Iteration 4	27.67 runs/min
Iteration 5	28.08 runs/min
Iteration 6	27.07 runs/min
Iteration 7	27.58 runs/min
Iteration 8	28.34 runs/min
Iteration 9	27.78 runs/min
Iteration 10	27.47 runs/min
Arithmetic Mean: 27.4 ± 0.44 (1.6%)
```
The benchmark seems to show a performance increase of ~9% when going from non-LTO to LTO.
Comparing non-LTO to LTO+PGO (`firefox-bin`) there is a substantial performance increase of ~23%.
Comparing LTO to LTO+PGO shows LTO helps us get closer but not quite to the `firefox-bin` numbers, which `firefox-bin` providing ~13% increase over plain LTO.

This is a considerably old machine so I am not sure how accurate the benchmark results are but I can give my opinion saying it feels smoother.
