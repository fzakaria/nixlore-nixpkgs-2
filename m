From: "Elserjo" <Elserjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: virtualbox-modules-7.0.8 with kernel 6.4.10
Date: Sat, 02 Sep 2023 16:09:48 +0000
Message-ID: <249138.c1703875635@nixpkgs.nixlore.dev>
In-Reply-To: <249138@nixpkgs.nixlore.dev>
References: <249138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249138#issuecomment-1703875635
X-GitHub-Login: Elserjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I get a similar error with 7.0.10:
> 
> ```
> make[2]: warning: -j8 forced in submake: resetting jobserver mode.
>   CC [M]  /build/virtualbox-7.0.10-modsrc/vboxnetadp/linux/VBoxNetAdp-linux.o
>   CC [M]  /build/virtualbox-7.0.10-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.o
>   CC [M]  /build/virtualbox-7.0.10-modsrc/vboxnetadp/VBoxNetAdp.o
>   CC [M]  /build/virtualbox-7.0.10-modsrc/vboxnetflt/VBoxNetFlt.o
>   CC [M]  /build/virtualbox-7.0.10-modsrc/vboxnetflt/SUPR0IdcClient.o
>   CC [M]  /build/virtualbox-7.0.10-modsrc/vboxnetflt/SUPR0IdcClientComponent.o
>   CC [M]  /build/virtualbox-7.0.10-modsrc/vboxnetflt/linux/SUPR0IdcClient-linux.o
> /build/virtualbox-7.0.10-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.c: In function 'vboxNetFltLinuxForwardToIntNetInner':
> /build/virtualbox-7.0.10-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.c:1570:40: error: implicit declaration of function 'skb_gso_segment'; did you mean 'skb_gso_reset'? [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration8;;]
>  1570 |             struct sk_buff *pSegment = skb_gso_segment(pBuf, 0 /*supported features*/);
>       |                                        ^~~~~~~~~~~~~~~
>       |                                        skb_gso_reset
> /build/virtualbox-7.0.10-modsrc/vboxnetflt/linux/VBoxNetFlt-linux.c:1570:40: warning: initialization of 'struct sk_buff *' from 'int' makes pointer from integer without a cast [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wint-conversion-Wint-conversion8;;]
>   LD [M]  /build/virtualbox-7.0.10-modsrc/vboxnetadp/vboxnetadp.o
> ```
> 
> Confirm that it still fails.
> 
> Kernel is `6.4.12`

exactly same on xanmod kernel 6.4.12
