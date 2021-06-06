From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Mix release closure size
Date: Sun, 06 Jun 2021 10:18:20 +0000
Message-ID: <125885.c855374347@nixpkgs.nixlore.dev>
In-Reply-To: <125885@nixpkgs.nixlore.dev>
References: <125885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125885#issuecomment-855374347
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should try to strip the debug info whether or not ERTS is included in the release, since stripping binaries is the default nix behaviour and leaving it might cause other issues.

I agree, did I mistakenly include some conditional in there? Or are you talking about stripping FOD deps?
including the stripping in buildMix and buildRebar3 should be enough right? Let me know if I missed something.

> Regarding the reference to erlang remaining, it might be a difference between darwin and linux? IMHO it's good enough if it works correctly on linux (just guessing that most people deploy their releases on linux)

I don't think it's a darwin specific thing unfortunately. I've pushed a fix. 
Here is the result
After
```
❯ nix path-info -rsSh ./result
/nix/store/4salp61q5ic2zw6s22ii0j8d7dxg1vfx-union-0.0.1                   38.9M  117.9M
/nix/store/4salp61q5ic2zw6s22ii0j8d7dxg1vfx-union-0.0.1                   38.9M  117.9M
/nix/store/64d69jqbz4s8ziqbpam41sd70w338ars-libcxx-7.1.0                   2.4M    2.9M
/nix/store/6q1rhqvyzxb3j5pb1h4qxsa0hh1i45wv-libcxxabi-7.1.0              533.3K  533.3K
/nix/store/892bqs4h7gck4qzysnj6s8niy9jk9qbn-libkrb5-1.18                   1.6M   19.8M
/nix/store/8f4wp5sdl08wrnj3ajsqrjbv7fw5lgv7-zlib-1.2.11                  102.2K  102.2K
/nix/store/96j2ai9h4f5kaqcnp9kvgbp2srr79xhx-openssl-1.1.1k                 3.1M   75.9M
/nix/store/az26q1v080bqfwhn8snapbscxgdw80qn-nghttp2-1.43.0-lib           167.4K  167.4K
/nix/store/cykikdmpsksd35xs8ppds7iwqa2rllzl-curl-7.76.1                  560.8K   25.8M
/nix/store/d4spin3lyclblj5lji2ih4axg19dfmfw-libssh2-1.9.0                233.5K    3.4M
/nix/store/f695vk4n50d3i528ldnf9rvnkciknm5y-libxml2-2.9.12                 1.4M    1.5M
/nix/store/f7f3gz636cqxkav7cy1nlldkwv2b22n1-swift-corefoundation           3.3M   72.8M
/nix/store/kdydav4gqzd91qlpprnjascbs5hs8qmg-ncurses-6.2                    3.2M    3.2M
/nix/store/npjd5jnk4chfz39lv0vm24f029ry6h6r-openssl-1.1.1k                 3.1M    3.1M
/nix/store/pcjan45rssdn01cxx3sjg70avjg6c3ni-bash-4.4-p23                 997.6K  997.6K
/nix/store/qhz9xpqbj6xvwmzxwspdixpr4px2l22j-ICU-66108                     39.4M   42.2M
/nix/store/riasnjlb9bb3d3gciv2aaz1ypxrg7hp3-brotli-1.0.9-lib               1.9M    1.9M
/nix/store/rvqdp9l0ncp69mcxfpf0vfmrafh8zqa8-Libsystem-1238.60.2           17.2M   17.2M
```

Before
```
❯ nix path-info -rsSh ./result
/nix/store/0b59aqc3caxpzpchckk0gwprswzcwbrp-union-0.0.1                   38.9M  430.0M
/nix/store/0b59aqc3caxpzpchckk0gwprswzcwbrp-union-0.0.1                   38.9M  430.0M
/nix/store/1knyy6r1amp2ljac9vw40p2jhfyncmr0-libpng-apng-1.6.37           224.6K   73.0M
/nix/store/2xl8fi80j9cnw9b1g4mlshw0b053f1w3-libtiff-4.2.0                541.2K   75.1M
/nix/store/64d69jqbz4s8ziqbpam41sd70w338ars-libcxx-7.1.0                   2.4M    2.9M
/nix/store/68k2mip5z11s174smr88nyk030gzziyr-wxmac-3.0.5.1                 23.8M  101.2M
/nix/store/6q1rhqvyzxb3j5pb1h4qxsa0hh1i45wv-libcxxabi-7.1.0              533.3K  533.3K
/nix/store/892bqs4h7gck4qzysnj6s8niy9jk9qbn-libkrb5-1.18                   1.6M   19.8M
/nix/store/8f4wp5sdl08wrnj3ajsqrjbv7fw5lgv7-zlib-1.2.11                  102.2K  102.2K
/nix/store/8kpxw5na07ggdl2bs8kiwysif7120r6g-gawk-5.1.0                   851.4K  851.4K
/nix/store/96j2ai9h4f5kaqcnp9kvgbp2srr79xhx-openssl-1.1.1k                 3.1M   75.9M
/nix/store/az26q1v080bqfwhn8snapbscxgdw80qn-nghttp2-1.43.0-lib           167.4K  167.4K
/nix/store/cykikdmpsksd35xs8ppds7iwqa2rllzl-curl-7.76.1                  560.8K   25.8M
/nix/store/d4spin3lyclblj5lji2ih4axg19dfmfw-libssh2-1.9.0                233.5K    3.4M
/nix/store/f695vk4n50d3i528ldnf9rvnkciknm5y-libxml2-2.9.12                 1.4M    1.5M
/nix/store/f7f3gz636cqxkav7cy1nlldkwv2b22n1-swift-corefoundation           3.3M   72.8M
/nix/store/fnzsi837b2xqqsfiq7hb61v5xka98avl-gnused-4.8                   225.5K  225.5K
/nix/store/gp66lmwwgdajy37jy8sd2bsas2skbj49-libdeflate-1.7               312.2K   73.1M
/nix/store/jqxz1amfzfyb7ia9za27qmgcbqiljda4-pcre-8.44                    593.9K  593.9K
/nix/store/kdydav4gqzd91qlpprnjascbs5hs8qmg-ncurses-6.2                    3.2M    3.2M
/nix/store/na20is4sdzs5qk4vnkdwg3mawyjvgnmm-libjpeg-turbo-2.0.6            1.4M   74.1M
/nix/store/npjd5jnk4chfz39lv0vm24f029ry6h6r-openssl-1.1.1k                 3.1M    3.1M
/nix/store/ns3p9vvi7amw7qj578dmi5jk31rcxl0d-expat-2.2.10                 202.4K   73.0M
/nix/store/p6p6bav2z2wkm1ljgbl9l88vgph10b1v-erlang-24.0.2                282.6M  391.1M
/nix/store/pcjan45rssdn01cxx3sjg70avjg6c3ni-bash-4.4-p23                 997.6K  997.6K
/nix/store/pgnb12anscja205zycd2l994028vas2b-libiconv-50                    1.0M    1.0M
/nix/store/qhz9xpqbj6xvwmzxwspdixpr4px2l22j-ICU-66108                     39.4M   42.2M
/nix/store/riasnjlb9bb3d3gciv2aaz1ypxrg7hp3-brotli-1.0.9-lib               1.9M    1.9M
/nix/store/rvqdp9l0ncp69mcxfpf0vfmrafh8zqa8-Libsystem-1238.60.2           17.2M   17.2M
/nix/store/wa17lvmcd6c0ksx6vpqzsm2x1cwjnach-xz-5.2.5                     152.6K  152.6K
/nix/store/y4icdyy6nfbsjirjr0vyz9kch6hyngyc-gnugrep-3.6                  278.6K    2.8M
```

curious to see other results.
