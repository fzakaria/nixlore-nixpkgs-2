From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] input-fonts: update hash
Date: Mon, 05 Apr 2021 11:01:45 +0000
Message-ID: <118049.c813338951@nixpkgs.nixlore.dev>
In-Reply-To: <118049@nixpkgs.nixlore.dev>
References: <118049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118049#issuecomment-813338951
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the zip file is generated on download so `requireFile` will not really work.

```
├── Input_Fonts/InputSans/InputSansCondensed/InputSansCondensed-Medium.ttf
│ ├── showttf {}
│ │ @@ -4,36 +4,36 @@
│ │  GSUB checksum=1d174998 actual=1d174998 diff=0 offset=125008 len=2994
│ │  OS/2 checksum=5d32faab actual=5d32faab diff=0 offset=392 len=96
│ │  cmap checksum=d480d6d4 actual=d480d6d4 diff=0 offset=4172 len=7822
│ │  cvt  checksum=07860223 actual=07860223 diff=0 offset=12620 len=40
│ │  fpgm checksum=06569c34 actual=06569c34 diff=0 offset=11996 len=371
│ │  gasp checksum=00070007 actual=00070007 diff=0 offset=116656 len=12
│ │  glyf checksum=622fe42e actual=622fe42e diff=0 offset=14504 len=89644
│ │ -head checksum=0f3b3df6 actual=ce089203 diff=c133aff5 offset=268 len=54
│ │ +head checksum=0f432b8c actual=ce00a46d diff=c1438fe1 offset=268 len=54
│ │  hhea checksum=082f078d actual=082f078d diff=0 offset=324 len=36
│ │  hmtx checksum=b4595424 actual=b4595424 diff=0 offset=488 len=3684
│ │  loca checksum=fc4d4f84 actual=fc4d4f84 diff=0 offset=12660 len=1844
│ │  maxp checksum=069f05b0 actual=069f05b0 diff=0 offset=360 len=32
│ │  name checksum=1936caa6 actual=1936caa6 diff=0 offset=104148 len=1610
│ │  post checksum=0206a688 actual=0206a688 diff=0 offset=105760 len=10893
│ │  prep checksum=1aa6867f actual=1aa6867f diff=0 offset=12368 len=250
│ │  
│ │  HEAD table (at 268)
│ │  	Version=1
│ │  	fontRevision=1.10001
│ │ -	checksumAdj=becd540d
│ │ +	checksumAdj=bebd78e1
│ │  	magicNumber=5f0f3cf5 (0x5f0f3cf5, diff=0)
│ │  	flags=9 baseline_at_0 ppem_to_int 
│ │  	unitsPerEm=1100
│ │  	create[0]=0
│ │  	 create[1]=cf6536eb
│ │  	File created: Sat Apr  5 04:28:27 2014
│ │  	modtime[0]=0
│ │ -	 modtime[1]=dc88a874
│ │ -	File modified: Tue Mar 30 10:05:40 2021
│ │ +	 modtime[1]=dc90960a
│ │ +	File modified: Mon Apr  5 10:25:14 2021
│ │  	xmin=-239
│ │  	ymin=-450
│ │  	xmax=1311
│ │  	ymax=1400
│ │  	macstyle=0
│ │  	lowestppem=6
│ │  	fontdirhint=2 left to right and neutrals
```
