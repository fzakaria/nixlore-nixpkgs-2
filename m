From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samtools: pull upstream fix for ncurses-6.3
Date: Fri, 26 Nov 2021 18:37:04 +0000
Message-ID: <147499.c980275502@nixpkgs.nixlore.dev>
In-Reply-To: <147499@nixpkgs.nixlore.dev>
References: <147499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147499#issuecomment-980275502
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Naive `1.13` -> `1.14` bump fails to build for me against current `master` as:

```
samtools> bam_import.c:180:35: error: 'FASTQ_OPT_NAME2' undeclared (first use in this function); did you mean 'FASTQ_OPT_RNUM'?
samtools>   180 |             hts_set_opt(fp_in[i], FASTQ_OPT_NAME2, 1);
samtools>       |                                   ^~~~~~~~~~~~~~~
samtools>       |                                   FASTQ_OPT_RNUM
```
