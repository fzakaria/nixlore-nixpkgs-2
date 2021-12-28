From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20211122 -> 20211222
Date: Tue, 28 Dec 2021 08:49:47 +0000
Message-ID: <152087.c1001944582@nixpkgs.nixlore.dev>
In-Reply-To: <152087@nixpkgs.nixlore.dev>
References: <152087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152087#issuecomment-1001944582
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbedo tebreak seems to fail for unrelated rasons:

```
samtools/bam_import.c.pysam.c: In function ‘import_fastq’:
samtools/bam_import.c.pysam.c:182:35: error: ‘FASTQ_OPT_NAME2’ undeclared (first use in this function); did you mean ‘FASTQ_OPT_RNUM’?
  182 |             hts_set_opt(fp_in[i], FASTQ_OPT_NAME2, 1);
      |                                   ^~~~~~~~~~~~~~~
      |                                   FASTQ_OPT_RNUM
samtools/bam_import.c.pysam.c:182:35: note: each undeclared identifier is reported only once for each function it appears in
error: command '/nix/store/7wn7xx8faqirzkvh5iwj26b024jzg09p-gcc-wrapper-10.3.0/bin/gcc' failed with exit code 1
error: builder for '/nix/store/qvnq49lka5fivzcmm4q8p54gjhkbmc0y-python3.9-pysam-0.18.0.drv' failed with exit code 1;
       last 10 log lines:
       > gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/nix/store/ncs78mrak2xnlc0hgar5lc1sfkka02j7-htslib-1.13/include -I/build/source
-I/build/source/samtools/lz4 -I/build/source/bcftools -I/build/source/pysam -I/build/source -I/nix/store/rppr9s436950i1dlzknbmz40m2xqqnxc-python3-3.9.9/include/pyth
amtools/bam_fastq.c.pysam.c -o build/temp.linux-x86_64-3.9/samtools/bam_fastq.c.pysam.o -Wno-unused -Wno-strict-prototypes -Wno-sign-compare -Wno-error=declaration-
ement
       > gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/nix/store/ncs78mrak2xnlc0hgar5lc1sfkka02j7-htslib-1.13/include -I/build/source
-I/build/source/samtools/lz4 -I/build/source/bcftools -I/build/source/pysam -I/build/source -I/nix/store/rppr9s436950i1dlzknbmz40m2xqqnxc-python3-3.9.9/include/pyth
amtools/bam_flags.c.pysam.c -o build/temp.linux-x86_64-3.9/samtools/bam_flags.c.pysam.o -Wno-unused -Wno-strict-prototypes -Wno-sign-compare -Wno-error=declaration-
ement
       > gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/nix/store/ncs78mrak2xnlc0hgar5lc1sfkka02j7-htslib-1.13/include -I/build/source
-I/build/source/samtools/lz4 -I/build/source/bcftools -I/build/source/pysam -I/build/source -I/nix/store/rppr9s436950i1dlzknbmz40m2xqqnxc-python3-3.9.9/include/pyth
amtools/bam_import.c.pysam.c -o build/temp.linux-x86_64-3.9/samtools/bam_import.c.pysam.o -Wno-unused -Wno-strict-prototypes -Wno-sign-compare -Wno-error=declaratio
atement
       > samtools/bam_import.c.pysam.c: In function ‘import_fastq’:
       > samtools/bam_import.c.pysam.c:182:35: error: ‘FASTQ_OPT_NAME2’ undeclared (first use in this function); did you mean ‘FASTQ_OPT_RNUM’?
       >   182 |             hts_set_opt(fp_in[i], FASTQ_OPT_NAME2, 1);
       >       |                                   ^~~~~~~~~~~~~~~
       >       |                                   FASTQ_OPT_RNUM
```
