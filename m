From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: fix enableOptimizations with clang
Date: Wed, 01 Jun 2022 09:06:00 +0000
Message-ID: <164174.c1143333323@nixpkgs.nixlore.dev>
In-Reply-To: <164174@nixpkgs.nixlore.dev>
References: <164174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164174#issuecomment-1143333323
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me.

```
py310-gcc.json
==============

Performance version: 1.0.5
Report on Linux-5.17.9-x86_64-with-glibc2.34
Number of logical CPUs: 12
Start date: 2022-06-01 02:54:26.396373
End date: 2022-06-01 03:16:53.896042

py310-clang-pgo-new.json
========================

Performance version: 1.0.5
Report on Linux-5.17.9-x86_64-with-glibc2.34
Number of logical CPUs: 12
Start date: 2022-06-01 10:43:33.320156
End date: 2022-06-01 11:04:06.109152

### 2to3 ###
Mean +- std dev: 466 ms +- 13 ms -> 411 ms +- 13 ms: 1.14x faster
Significant (t=23.85)

### chameleon ###
Mean +- std dev: 11.8 ms +- 0.3 ms -> 10.9 ms +- 0.3 ms: 1.08x faster
Significant (t=17.56)

### chaos ###
Mean +- std dev: 148 ms +- 3 ms -> 127 ms +- 4 ms: 1.17x faster
Significant (t=32.88)

### crypto_pyaes ###
Mean +- std dev: 148 ms +- 3 ms -> 143 ms +- 3 ms: 1.03x faster
Significant (t=8.40)

### deltablue ###
Mean +- std dev: 10.4 ms +- 0.1 ms -> 8.8 ms +- 0.2 ms: 1.18x faster
Significant (t=53.44)

### django_template ###
Mean +- std dev: 69.9 ms +- 1.2 ms -> 57.4 ms +- 1.8 ms: 1.22x faster
Significant (t=44.47)

### dulwich_log ###
Mean +- std dev: 117 ms +- 3 ms -> 99 ms +- 2 ms: 1.18x faster
Significant (t=44.30)

### fannkuch ###
Mean +- std dev: 594 ms +- 6 ms -> 544 ms +- 13 ms: 1.09x faster
Significant (t=26.82)

### float ###
Mean +- std dev: 138 ms +- 3 ms -> 126 ms +- 4 ms: 1.10x faster
Significant (t=18.58)

### genshi_text ###
Mean +- std dev: 40.0 ms +- 1.1 ms -> 35.8 ms +- 1.2 ms: 1.12x faster
Significant (t=19.99)

### genshi_xml ###
Mean +- std dev: 89.7 ms +- 4.1 ms -> 72.9 ms +- 1.8 ms: 1.23x faster
Significant (t=29.32)

### go ###
Mean +- std dev: 297 ms +- 7 ms -> 277 ms +- 9 ms: 1.07x faster
Significant (t=12.98)

### hexiom ###
Mean +- std dev: 12.2 ms +- 0.1 ms -> 11.6 ms +- 0.8 ms: 1.05x faster
Significant (t=5.89)

### html5lib ###
Mean +- std dev: 114 ms +- 4 ms -> 101 ms +- 6 ms: 1.13x faster
Significant (t=13.08)

### json_dumps ###
Mean +- std dev: 16.7 ms +- 0.4 ms -> 14.6 ms +- 0.2 ms: 1.14x faster
Significant (t=35.26)

### json_loads ###
Mean +- std dev: 31.2 us +- 1.4 us -> 27.3 us +- 0.4 us: 1.14x faster
Significant (t=21.33)

### logging_format ###
Mean +- std dev: 14.8 us +- 0.2 us -> 11.5 us +- 0.4 us: 1.29x faster
Significant (t=52.49)

### logging_silent ###
Mean +- std dev: 245 ns +- 8 ns -> 203 ns +- 7 ns: 1.21x faster
Significant (t=29.21)

### logging_simple ###
Mean +- std dev: 13.1 us +- 0.3 us -> 10.2 us +- 0.3 us: 1.29x faster
Significant (t=50.18)

### mako ###
Mean +- std dev: 19.5 ms +- 0.3 ms -> 18.5 ms +- 0.3 ms: 1.05x faster
Significant (t=19.36)

### meteor_contest ###
Mean +- std dev: 131 ms +- 5 ms -> 122 ms +- 4 ms: 1.08x faster
Significant (t=12.12)

### nbody ###
Mean +- std dev: 180 ms +- 6 ms -> 163 ms +- 3 ms: 1.11x faster
Significant (t=19.57)

### nqueens ###
Mean +- std dev: 136 ms +- 3 ms -> 121 ms +- 3 ms: 1.12x faster
Significant (t=28.25)

### pathlib ###
Mean +- std dev: 26.2 ms +- 0.7 ms -> 20.6 ms +- 0.9 ms: 1.27x faster
Significant (t=38.32)

### pickle ###
Mean +- std dev: 13.3 us +- 0.3 us -> 11.2 us +- 0.2 us: 1.19x faster
Significant (t=43.70)

### pickle_dict ###
Mean +- std dev: 30.5 us +- 1.3 us -> 24.3 us +- 0.6 us: 1.25x faster
Significant (t=32.73)

### pickle_list ###
Mean +- std dev: 4.80 us +- 0.07 us -> 3.92 us +- 0.12 us: 1.22x faster
Significant (t=49.93)

### pickle_pure_python ###
Mean +- std dev: 618 us +- 17 us -> 543 us +- 14 us: 1.14x faster
Significant (t=26.55)

### pidigits ###
Mean +- std dev: 216 ms +- 2 ms -> 217 ms +- 6 ms: 1.01x slower
Not significant

### pyflate ###
Mean +- std dev: 837 ms +- 22 ms -> 772 ms +- 11 ms: 1.08x faster
Significant (t=20.65)

### python_startup ###
Mean +- std dev: 12.2 ms +- 0.6 ms -> 10.9 ms +- 0.1 ms: 1.12x faster
Significant (t=30.14)

### python_startup_no_site ###
Mean +- std dev: 8.11 ms +- 0.18 ms -> 7.39 ms +- 0.10 ms: 1.10x faster
Significant (t=51.14)

### raytrace ###
Mean +- std dev: 696 ms +- 10 ms -> 541 ms +- 9 ms: 1.29x faster
Significant (t=87.14)

### regex_compile ###
Mean +- std dev: 236 ms +- 10 ms -> 207 ms +- 5 ms: 1.14x faster
Significant (t=19.71)

### regex_dna ###
Mean +- std dev: 199 ms +- 8 ms -> 208 ms +- 5 ms: 1.04x slower
Significant (t=-6.85)

### regex_effbot ###
Mean +- std dev: 3.39 ms +- 0.05 ms -> 3.77 ms +- 0.07 ms: 1.11x slower
Significant (t=-34.84)

### regex_v8 ###
Mean +- std dev: 28.0 ms +- 0.7 ms -> 26.5 ms +- 1.0 ms: 1.06x faster
Significant (t=10.18)

### richards ###
Mean +- std dev: 108 ms +- 3 ms -> 90 ms +- 3 ms: 1.20x faster
Significant (t=33.59)

### scimark_fft ###
Mean +- std dev: 491 ms +- 10 ms -> 478 ms +- 15 ms: 1.03x faster
Significant (t=5.93)

### scimark_lu ###
Mean +- std dev: 212 ms +- 4 ms -> 203 ms +- 4 ms: 1.05x faster
Significant (t=14.65)

### scimark_monte_carlo ###
Mean +- std dev: 134 ms +- 2 ms -> 119 ms +- 2 ms: 1.12x faster
Significant (t=34.29)

### scimark_sor ###
Mean +- std dev: 254 ms +- 6 ms -> 224 ms +- 4 ms: 1.14x faster
Significant (t=34.26)

### scimark_sparse_mat_mult ###
Mean +- std dev: 6.82 ms +- 0.07 ms -> 6.34 ms +- 0.45 ms: 1.08x faster
Significant (t=8.17)

### spectral_norm ###
Mean +- std dev: 186 ms +- 5 ms -> 170 ms +- 5 ms: 1.10x faster
Significant (t=17.90)

### sqlalchemy_declarative ###
Mean +- std dev: 201 ms +- 8 ms -> 179 ms +- 5 ms: 1.12x faster
Significant (t=17.40)

### sqlalchemy_imperative ###
Mean +- std dev: 32.7 ms +- 1.1 ms -> 27.6 ms +- 1.0 ms: 1.18x faster
Significant (t=26.90)

### sqlite_synth ###
Mean +- std dev: 3.40 us +- 0.08 us -> 2.82 us +- 0.07 us: 1.21x faster
Significant (t=43.95)

### sympy_expand ###
Mean +- std dev: 773 ms +- 16 ms -> 624 ms +- 13 ms: 1.24x faster
Significant (t=55.51)

### sympy_integrate ###
Mean +- std dev: 31.6 ms +- 0.7 ms -> 27.9 ms +- 1.0 ms: 1.13x faster
Significant (t=23.85)

### sympy_str ###
Mean +- std dev: 459 ms +- 11 ms -> 377 ms +- 7 ms: 1.22x faster
Significant (t=47.91)

### sympy_sum ###
Mean +- std dev: 248 ms +- 3 ms -> 215 ms +- 5 ms: 1.15x faster
Significant (t=43.20)

### telco ###
Mean +- std dev: 8.68 ms +- 0.20 ms -> 6.92 ms +- 0.13 ms: 1.25x faster
Significant (t=56.63)

### tornado_http ###
Mean +- std dev: 201 ms +- 6 ms -> 173 ms +- 6 ms: 1.16x faster
Significant (t=25.83)

### unpack_sequence ###
Mean +- std dev: 58.4 ns +- 1.3 ns -> 64.1 ns +- 0.7 ns: 1.10x slower
Significant (t=-30.47)

### unpickle ###
Mean +- std dev: 17.0 us +- 0.7 us -> 14.8 us +- 0.3 us: 1.15x faster
Significant (t=23.68)

### unpickle_list ###
Mean +- std dev: 5.60 us +- 0.21 us -> 4.44 us +- 0.07 us: 1.26x faster
Significant (t=39.84)

### unpickle_pure_python ###
Mean +- std dev: 420 us +- 10 us -> 374 us +- 8 us: 1.13x faster
Significant (t=28.23)

### xml_etree_generate ###
Mean +- std dev: 121 ms +- 2 ms -> 106 ms +- 2 ms: 1.13x faster
Significant (t=39.80)

### xml_etree_iterparse ###
Mean +- std dev: 127 ms +- 3 ms -> 118 ms +- 3 ms: 1.08x faster
Significant (t=17.78)

### xml_etree_parse ###
Mean +- std dev: 173 ms +- 3 ms -> 170 ms +- 3 ms: 1.02x faster
Not significant

### xml_etree_process ###
Mean +- std dev: 99.9 ms +- 1.4 ms -> 85.1 ms +- 1.2 ms: 1.17x faster
Significant (t=61.61)
