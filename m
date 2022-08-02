From: "darichey" <darichey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fails to build Parcel on macOS (nodePackages.parcel)
Date: Tue, 02 Aug 2022 20:33:45 +0000
Message-ID: <179640.c1203186963@nixpkgs.nixlore.dev>
In-Reply-To: <179640@nixpkgs.nixlore.dev>
References: <179640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179640#issuecomment-1203186963
X-GitHub-Login: darichey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue on nixos:
```
~ λ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.56, NixOS, 22.11 (Raccoon)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos-21.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
@nix { "action": "setPhase", "phase": "installPhase" }
installing
unpacking source archive /nix/store/acdvlrxybizqajdi1mwa52ar5jc2mgry-parcel-2.6.1.tgz
unpacking source archive /nix/store/40g38ih85kvaxr7spx7hgjic8skbr2g9-code-frame-7.16.7.tgz
unpacking source archive /nix/store/waypzlk593khc08m0yrvah4y0rzkcvd3-helper-validator-identifier-7.16.7.tgz
unpacking source archive /nix/store/3bfbqb8ncl93nfiawksdr8kyg28dqrwx-highlight-7.17.12.tgz
unpacking source archive /nix/store/pxw9nmkd3jyx7sdbkwd509i2y1sq4hsg-chalk-2.4.2.tgz
unpacking source archive /nix/store/frm0bki976j92y3jn8b229jwsmc6i24a-gen-mapping-0.3.1.tgz
unpacking source archive /nix/store/akbv9dgfanjzp0hlcw6gb4scpbsixlxc-resolve-uri-3.0.7.tgz
unpacking source archive /nix/store/j39y0h2k0ln1mh863fa14v4g1vka6lhs-set-array-1.1.1.tgz
unpacking source archive /nix/store/ypv9br9mr9xhj5qr6s9cni5q892dh068-source-map-0.3.2.tgz
unpacking source archive /nix/store/9r5sswzgkd593wjala5x2m4cb0iaah1h-sourcemap-codec-1.4.13.tgz
unpacking source archive /nix/store/iys3zswq4dp9izhlyfhcf7idfgxggwgf-trace-mapping-0.3.13.tgz
unpacking source archive /nix/store/qm9b6yyc4h9d5nazs1chxln4nbyxllki-common-0.15.12.tgz
unpacking source archive /nix/store/k3i6mvkn0gpxr6pc1hd0aw7ibciqi3mc-lr-0.15.8.tgz
unpacking source archive /nix/store/9zzdfvy8h85hxkp2vdy98bjbjfsp7c2h-lmdb-darwin-arm64-2.5.2.tgz
unpacking source archive /nix/store/a0ka148k4c0bg9aflgi6zpvlijlaasfz-lmdb-darwin-x64-2.5.2.tgz
unpacking source archive /nix/store/l0p5c6ysxaihbxbkdlyjrzlpqigdbkvx-lmdb-linux-arm-2.5.2.tgz
unpacking source archive /nix/store/5k3h1xj38knv3cwz76xjvbl88zc36f7f-lmdb-linux-arm64-2.5.2.tgz
unpacking source archive /nix/store/y273cry1lnk5wxsnh5y2lkx2jckf615x-lmdb-linux-x64-2.5.2.tgz
unpacking source archive /nix/store/6b9plra0id928cn3m06klkd5fwvwls07-lmdb-win32-x64-2.5.2.tgz
unpacking source archive /nix/store/v3pixmfw876f8vmis2mzi40lvjby6xwh-json-sourcemap-0.1.0.tgz
unpacking source archive /nix/store/hs03hj605q5pahvn9xybsxk9fwad2nsj-msgpackr-extract-darwin-arm64-2.0.2.tgz
unpacking source archive /nix/store/0397gdzj13gqhxzsv3sqsx04szimxmz9-msgpackr-extract-darwin-x64-2.0.2.tgz
unpacking source archive /nix/store/z50pf8xslfgkkf82rb5yg4zj1ldw5a2k-msgpackr-extract-linux-arm-2.0.2.tgz
unpacking source archive /nix/store/wk1r1sc2wvxgsphf711hqzm7a41wzrm8-msgpackr-extract-linux-arm64-2.0.2.tgz
unpacking source archive /nix/store/h7466gmp023wlq13nln1gr83jwiamcsc-msgpackr-extract-linux-x64-2.0.2.tgz
unpacking source archive /nix/store/kfspxck8s2xmlrjilnfgdz6qz9qvi6vq-msgpackr-extract-win32-x64-2.0.2.tgz
unpacking source archive /nix/store/rqx0jyr35mz236l79ng1ws6z05yi63p3-bundler-default-2.6.1.tgz
unpacking source archive /nix/store/l93cpq92vkgms0661p3b8l65m9vxbbra-cache-2.6.1.tgz
unpacking source archive /nix/store/2gpf97pkikj1pxc9m9g66qff9zla40r6-codeframe-2.6.1.tgz
unpacking source archive /nix/store/ivsdsc34gd1sys8n3fz2c9f0aws7m82d-compressor-raw-2.6.1.tgz
unpacking source archive /nix/store/aj3z29id96k6nzqa9s96srfx05b0kdy8-config-default-2.6.1.tgz
unpacking source archive /nix/store/b6la58z6bp9ndqg7yxdycn15wg855w7p-core-2.6.1.tgz
unpacking source archive /nix/store/f7v8scsycshhb6kvh82vd1pmbxiawqj2-css-1.10.1.tgz
unpacking source archive /nix/store/fz6wjvc4fdgd1n9ivpf2yalwsii9mgsm-css-darwin-arm64-1.10.1.tgz
unpacking source archive /nix/store/iq32mvgyz4hraikhwb119lrm5j6z8hh6-css-darwin-x64-1.10.1.tgz
unpacking source archive /nix/store/kky6h6wgz2bka5cvn835jw73ymw89lih-css-linux-arm-gnueabihf-1.10.1.tgz
unpacking source archive /nix/store/rxxh79kawqxnv7if10dwqasp7s7zkrfp-css-linux-arm64-gnu-1.10.1.tgz
unpacking source archive /nix/store/wdwp40n4xrga5006k9mviyiav3gaabga-css-linux-arm64-musl-1.10.1.tgz
unpacking source archive /nix/store/5lkaxp6zm4wzdmn85vambgi8hr5xbkav-css-linux-x64-gnu-1.10.1.tgz
unpacking source archive /nix/store/fxjjimi6mcnw1ncgs9pxqr1jjsprykmk-css-linux-x64-musl-1.10.1.tgz
unpacking source archive /nix/store/3z4yx60qkw1sczb9kw697bn4ppyj8yai-css-win32-x64-msvc-1.10.1.tgz
unpacking source archive /nix/store/r5jsw945hsmww52p98f13rfsg9pkczbj-diagnostic-2.6.1.tgz
unpacking source archive /nix/store/n6605baj91l47a7aaifbaxawa7ckcli0-events-2.6.1.tgz
unpacking source archive /nix/store/zsydnibbwzbwm2d401frm4zsnbj1r1vp-fs-2.6.1.tgz
unpacking source archive /nix/store/shxy7aqqgrdq2bzq39k4pc5x2i97hlya-fs-search-2.6.1.tgz
unpacking source archive /nix/store/mhsgfgba0y9m52gv11qjzkvbgjb0vjc0-graph-2.6.1.tgz
unpacking source archive /nix/store/fq110i12yc33gyw3vq9xm6n0j6x13m7f-hash-2.6.1.tgz
unpacking source archive /nix/store/in0ll7v76nyhmzal5g656g3lc7jhnlsz-logger-2.6.1.tgz
unpacking source archive /nix/store/ili6d26qz77jb3n6cjhx1w2myqg1wafx-markdown-ansi-2.6.1.tgz
unpacking source archive /nix/store/azafi3n6ybls6585s6c3s4sv8wjqm8id-namer-default-2.6.1.tgz
unpacking source archive /nix/store/07q14ksbcz0sblkv3cs85rvl7n8gbn22-node-resolver-core-2.6.1.tgz
unpacking source archive /nix/store/mrsbfjshq429py9q4xjlar9f9g94sri7-optimizer-css-2.6.1.tgz
unpacking source archive /nix/store/dm5hqd2xncdz9k8xsas6rplfly0swh13-optimizer-htmlnano-2.6.1.tgz
unpacking source archive /nix/store/3w9a5glkiwp6cdhiwywzfa6kynhhbpg9-optimizer-image-2.6.1.tgz
unpacking source archive /nix/store/jzbv10dybbpx0xayn4hjd9k0mm0p7pd5-optimizer-svgo-2.6.1.tgz
unpacking source archive /nix/store/x7bhphlgqhw0gj23qcdx06579idzmasb-optimizer-terser-2.6.1.tgz
unpacking source archive /nix/store/r5vpshs9w3b68bwkiqz2gw49h9b9s17y-package-manager-2.6.1.tgz
unpacking source archive /nix/store/zqdfyzcdm5fazimpdmllibh3asrhlk46-packager-css-2.6.1.tgz
unpacking source archive /nix/store/hq55m8y5w8klmiarwklfsxc0gz89899s-packager-html-2.6.1.tgz
unpacking source archive /nix/store/49sd7nd80ll86mq0d6aa1scd8qa0qd3q-packager-js-2.6.1.tgz
unpacking source archive /nix/store/1y4dig211gv4apck08mby0dfgh49anmp-packager-raw-2.6.1.tgz
unpacking source archive /nix/store/l17l26qmvy1gkl9pbw40xx4igddmw2gj-packager-svg-2.6.1.tgz
unpacking source archive /nix/store/8ykyjha1xf7g5f95b4ssdh27r7zafs1h-plugin-2.6.1.tgz
unpacking source archive /nix/store/sgwzbg56qx019zanmgwb1sl84cj4c6cn-reporter-cli-2.6.1.tgz
unpacking source archive /nix/store/0fv10p43zfbk0zcjzfbxg3ssmf23vc0f-reporter-dev-server-2.6.1.tgz
unpacking source archive /nix/store/v0f536qxgnk4l57xw6azjr7dbil0xgvm-resolver-default-2.6.1.tgz
unpacking source archive /nix/store/129adpcqqcpq9hy60vk83cxwg4xp3sqk-runtime-browser-hmr-2.6.1.tgz
unpacking source archive /nix/store/qdjp9lv1rfp7007b9lpa1b44yizdnd5x-runtime-js-2.6.1.tgz
unpacking source archive /nix/store/y7dyp73qsxwycjsbrzij9afn3py4551s-runtime-react-refresh-2.6.1.tgz
unpacking source archive /nix/store/yih0ia38d2ryw88rar8nykr5095dniwa-runtime-service-worker-2.6.1.tgz
unpacking source archive /nix/store/bgda6wbhrkn4gbf57icim461qh8rck11-source-map-2.0.5.tgz
unpacking source archive /nix/store/0ans9597jy4bafysbd09ld43sfgf4mb1-transformer-babel-2.6.1.tgz
unpacking source archive /nix/store/dvs8va4gydsx6kfwkkfg422mch0h0mzn-transformer-css-2.6.1.tgz
unpacking source archive /nix/store/37b3q9p3cb7imaswlwhkjv1jhli5kxm9-transformer-html-2.6.1.tgz
unpacking source archive /nix/store/hw6573kfvnfniwf1f23pz58xgjfkn4xm-posthtml-parser-0.10.2.tgz
unpacking source archive /nix/store/xx4709nidpnvg1alpign1q9cv9vwjld1-transformer-image-2.6.1.tgz
unpacking source archive /nix/store/q9cn8zklvq14hns9vzfs5jp7cbm7db0s-transformer-js-2.6.1.tgz
unpacking source archive /nix/store/klam0rp61bgh4ch8vyrwykr5fhrp6zwv-transformer-json-2.6.1.tgz
unpacking source archive /nix/store/4j4chvy2k67bri72hgds5vj2d5ifi8bk-transformer-postcss-2.6.1.tgz
unpacking source archive /nix/store/0sxjnvrck601vs2z2hna2vljlgvq5glj-transformer-posthtml-2.6.1.tgz
unpacking source archive /nix/store/hw6573kfvnfniwf1f23pz58xgjfkn4xm-posthtml-parser-0.10.2.tgz
unpacking source archive /nix/store/150wbzjwgzgzz7196mlh2mmin5vjd5nq-transformer-raw-2.6.1.tgz
unpacking source archive /nix/store/blxp7d9q1lvjwkgqmgpszkxfwsc1h4xj-transformer-react-refresh-wrap-2.6.1.tgz
unpacking source archive /nix/store/1fmyjjm6jrr3b8h5b0cwykayvs4b2n7m-transformer-svg-2.6.1.tgz
unpacking source archive /nix/store/hw6573kfvnfniwf1f23pz58xgjfkn4xm-posthtml-parser-0.10.2.tgz
unpacking source archive /nix/store/3l0bi3g5153g5ygmarc16gp39zql4sb8-types-2.6.1.tgz
unpacking source archive /nix/store/rs8vnl9040i1f83i9hf3rb1bmyxqr2wx-utils-2.6.1.tgz
unpacking source archive /nix/store/xv0616jnsfh8mdyn9y165fzlw0ndkp61-watcher-2.0.5.tgz
unpacking source archive /nix/store/dgnc65idrf9468grlx8pr9nrd9yi5zs1-node-addon-api-3.2.1.tgz
unpacking source archive /nix/store/rr2z7dfrifxiw3vcm4a0hzn91391w4gq-workers-2.6.1.tgz
unpacking source archive /nix/store/n3f65jgrq0ki6kkfzzv9imsmkgyqxf8c-helpers-0.4.2.tgz
unpacking source archive /nix/store/9pcjh8k8818my4gm1fydpkbcalgy1gfb-sax-0.2.0.tgz
unpacking source archive /nix/store/k6ryqlyxkpwrb1lv0pq3lxm50pz0lj2h-parse-json-4.0.0.tgz
unpacking source archive /nix/store/8w1a883dd2z2p7ssvfr1laz2ngpl8lrk-abortcontroller-polyfill-1.7.3.tgz
unpacking source archive /nix/store/84d4pl0hij79la6ap9ic0zzrc4f9pqvq-acorn-8.7.1.tgz
unpacking source archive /nix/store/03kmg89247yjd52b2c4jhsm37rs703rn-ansi-styles-3.2.1.tgz
unpacking source archive /nix/store/hryk033sidbjxnibmas3x1946d0hr0xk-base-x-3.0.9.tgz
unpacking source archive /nix/store/ykmnh8kpr4ca92hk9zvfaflqwzfrlxd6-boolbase-1.0.0.tgz
unpacking source archive /nix/store/4vr2y38rvxss1j4845v144wb8frsbf6w-browserslist-4.20.4.tgz
unpacking source archive /nix/store/0rkyy82q1xafhiai3frdxn08wj3j1n3w-buffer-from-1.1.2.tgz
unpacking source archive /nix/store/41r45k4q2nzdlc50sc1slnl4ybv6mmr7-callsites-3.1.0.tgz
unpacking source archive /nix/store/cp0v312kj75sjh9p3y7i220s9mviz4r7-caniuse-lite-1.0.30001358.tgz
unpacking source archive /nix/store/d23kj8clmzy76jsy5vrhs81gc4pnalas-chalk-4.1.2.tgz
unpacking source archive /nix/store/75fzpbkc8vr0k07vm1s2w7jbdkzhbg15-ansi-styles-4.3.0.tgz
unpacking source archive /nix/store/x60243664ibqmb5bnx5w0rsl7xbpf1rg-color-convert-2.0.1.tgz
unpacking source archive /nix/store/j61m49spvhshpil9z2qkjws4s2l4d2q3-color-name-1.1.4.tgz
unpacking source archive /nix/store/rdryr4bffc2pn4d216mignqwrxmlz49c-has-flag-4.0.0.tgz
unpacking source archive /nix/store/qcc93wmykn6q890myaxfjahb8qr516k4-supports-color-7.2.0.tgz
unpacking source archive /nix/store/adycpl55q1j8j1k970cwsx0fir31fipc-chrome-trace-event-1.0.3.tgz
unpacking source archive /nix/store/yq288in4rx2rmaxklr86cl9q1in4idkv-clone-2.1.2.tgz
unpacking source archive /nix/store/5hkvvgzr3vmwq1c8fsdhbabnyymk0gds-color-convert-1.9.3.tgz
unpacking source archive /nix/store/l0xf7qzqbnpcvhq2640w8m4daapigcf1-color-name-1.1.3.tgz
unpacking source archive /nix/store/i837601rviy35z125aghdz94abnd92h2-commander-7.2.0.tgz
unpacking source archive /nix/store/9qi9fz9pk8qixvwbl6dk4jharwi3kfyg-cosmiconfig-7.0.1.tgz
unpacking source archive /nix/store/4z9rqi143z2kr316qlixwc9id0gmkp16-css-select-4.3.0.tgz
unpacking source archive /nix/store/iiha3bs8878gahrs88i4ar0cz8bknyw7-css-tree-1.1.3.tgz
unpacking source archive /nix/store/cdvz76cba5hgs5zlizxgmn5q6ci9jfif-css-what-6.1.0.tgz
unpacking source archive /nix/store/0rdlfxq56pm3s8iwv5n1bm6n8k87q3r7-csso-4.2.0.tgz
unpacking source archive /nix/store/fyav5gqz22n45qh0w04vggvkn9kz6qac-detect-libc-1.0.3.tgz
unpacking source archive /nix/store/fii02rii1lh5y51h9m3yimsp1sls0xwi-dom-serializer-1.4.1.tgz
unpacking source archive /nix/store/38l1s0lmds45b29yz45rg03q3k1b0cc3-entities-2.2.0.tgz
unpacking source archive /nix/store/mh2cklgw63kmfvjmbfjkd3907k64sxm6-domelementtype-2.3.0.tgz
unpacking source archive /nix/store/8c5lxdjvhwlsrliml1m6flfjbrcfm0jd-domhandler-4.3.1.tgz
unpacking source archive /nix/store/xj921rlpys8qkj2inm8w40mjvsmqwy4a-domutils-2.8.0.tgz
unpacking source archive /nix/store/hlbqx92pl48gx6a6lqxrgfwsmbck8c87-dotenv-7.0.0.tgz
unpacking source archive /nix/store/ka51q8ciid89pk2qpissnki898xsv4ka-dotenv-expand-5.1.0.tgz
unpacking source archive /nix/store/g5603wdqs09c969vfff89crb2x2f7j8r-electron-to-chromium-1.4.164.tgz
unpacking source archive /nix/store/vy8h85h7v90wsnihhf3h1a4j6dyxn6rw-entities-3.0.1.tgz
unpacking source archive /nix/store/46h8g806fa1cmq8slhl0h6xjppnhj5px-error-ex-1.3.2.tgz
unpacking source archive /nix/store/ciiwsh2km0sfipm7rjilck2bkd64hgw8-escalade-3.1.1.tgz
unpacking source archive /nix/store/8b79fd5drada73db22bfcf9w6xcx0zgi-escape-string-regexp-1.0.5.tgz
unpacking source archive /nix/store/ariwpl9ww9bd9mh2ljlpj937qgmk7499-get-port-4.2.0.tgz
unpacking source archive /nix/store/57brql44rkp12f7b65jhnm00cwsa12pf-globals-13.15.0.tgz
unpacking source archive /nix/store/4k5gfwz4b9q6dbdpwfc1x4d07bf5cqyv-has-flag-3.0.0.tgz
unpacking source archive /nix/store/mf9vxpj4cgd6hgbkdwy7y5rwvnxmf6jh-htmlnano-2.0.2.tgz
unpacking source archive /nix/store/iavw4bkbjf2bbvp60jbjbv49md2rs8zz-htmlparser2-7.2.0.tgz
unpacking source archive /nix/store/6ic5l6r1c60k261ggsphhpqxdn6fpspl-import-fresh-3.3.0.tgz
unpacking source archive /nix/store/dkxffmpsv5mvmffqqm7qkrc402im0mnd-is-arrayish-0.2.1.tgz
unpacking source archive /nix/store/riqcr6kdlh4xgpsxny50sdmbsmi5pgv1-is-json-2.0.1.tgz
unpacking source archive /nix/store/2c0mshsly9wj7b8a5fw96a3j8xm8m0yh-js-tokens-4.0.0.tgz
unpacking source archive /nix/store/m59zskmiy0rdqi7vzi45sjmimv33hlyv-json-parse-even-better-errors-2.3.1.tgz
unpacking source archive /nix/store/yb8zi1cndcl142pk32g5g329y3rvhz7v-json5-2.2.1.tgz
unpacking source archive /nix/store/ql731kn7b778q1fpckr3zxkk9m8wgc0y-lines-and-columns-1.2.4.tgz
unpacking source archive /nix/store/93skkla812hfjzrnwjxqxw4dww6r748p-lmdb-2.5.2.tgz
unpacking source archive /nix/store/7rwvnbx7sadsv80s6mi3v7jfvf11yl7j-mdn-data-2.0.14.tgz
unpacking source archive /nix/store/x0giyq2lnn7v1w2n6ixf0wz03l0xlb9p-msgpackr-1.6.1.tgz
unpacking source archive /nix/store/6javs514ddk2mpa9r8gvyd48zy5z2n6q-msgpackr-extract-2.0.2.tgz
unpacking source archive /nix/store/dpp4dmg7cvrkn9knhrw7glf4lj53xsk6-node-gyp-build-optional-packages-5.0.2.tgz
unpacking source archive /nix/store/m05h86qxlfbg73xn40m8w8b8xjlprx0x-node-addon-api-4.3.0.tgz
unpacking source archive /nix/store/k1368ss5s8hcdlfa07cy45hkjql1x5wy-node-gyp-build-4.4.0.tgz
unpacking source archive /nix/store/x769wfl3j65v4m22sjbyqbg72a8126l9-node-gyp-build-optional-packages-5.0.3.tgz
unpacking source archive /nix/store/wpdpikf3kq1rv0n4djwiqqmqnnnkdyhq-node-releases-2.0.5.tgz
unpacking source archive /nix/store/k5gxfxzas046jr9qh3ii799gdx3sxc09-nth-check-2.1.1.tgz
unpacking source archive /nix/store/hqix43781fhd5y85vqzgxgmk0d5mqvlc-nullthrows-1.1.1.tgz
unpacking source archive /nix/store/7dq012vpw4vfi4xv3h9s5sqjlwi7ng25-ordered-binary-1.2.5.tgz
unpacking source archive /nix/store/8b5g8ymgsnbqymczmkzmksi9vhfw163y-parent-module-1.0.1.tgz
unpacking source archive /nix/store/biyk0vln8pknc52g8wh87n302bphk44j-parse-json-5.2.0.tgz
unpacking source archive /nix/store/qjvv9rghi83bqq5b4p9qwha0kqaakwsp-path-type-4.0.0.tgz
unpacking source archive /nix/store/4x397r32dg8h5mwb2x590lx17hpnrylw-picocolors-1.0.0.tgz
unpacking source archive /nix/store/v75l5i71c78v7zas2f9yl7x4n7nfrp03-postcss-value-parser-4.2.0.tgz
unpacking source archive /nix/store/rpigacygiypbfzmi1bilql6wvbwil0ij-posthtml-0.16.6.tgz
unpacking source archive /nix/store/6hf9r9cn62b7fzq2pmdm7k1sx4fr94q9-posthtml-parser-0.11.0.tgz
unpacking source archive /nix/store/v53vjzmnjqs4q6fm40mqihy85cic0a4l-posthtml-render-3.0.0.tgz
unpacking source archive /nix/store/kp8i12w15al51w4pp1dq668493bgkj3x-react-error-overlay-6.0.9.tgz
unpacking source archive /nix/store/i5q58rccdjkasy5v14n6wpbi128wg692-react-refresh-0.9.0.tgz
unpacking source archive /nix/store/fw16y9r8g9pc3fvrpvcbd71dgdms336m-regenerator-runtime-0.13.9.tgz
unpacking source archive /nix/store/qdl9cmmkhks2g59ds6yd0pbkdwbh04yx-resolve-from-4.0.0.tgz
unpacking source archive /nix/store/9cnrb44a4pgbfjpnc9v1045972vnndmw-safe-buffer-5.2.1.tgz
unpacking source archive /nix/store/gll14kwxsz9ggfhngafafh64rv4a02fr-semver-5.7.1.tgz
unpacking source archive /nix/store/p0pjjdrnxxbjpggssnnisrah2yhi4k0f-source-map-0.6.1.tgz
unpacking source archive /nix/store/f2npq6chv18gmm6k9nnwpkfh6mlwsfhj-source-map-support-0.5.21.tgz
unpacking source archive /nix/store/c5rimlr5lhjgh4n4x612fiqa0sj2qrcs-stable-0.1.8.tgz
unpacking source archive /nix/store/rqnp3mxxf03pnvnm7rd7vkz04gqmki3h-supports-color-5.5.0.tgz
unpacking source archive /nix/store/i8g8k15xj6lc1abaf9mrz7a4y8rm5kxf-svgo-2.8.0.tgz
unpacking source archive /nix/store/p33xpp7zzpj7rp0sia7sw105mvkl7qv1-term-size-2.2.1.tgz
unpacking source archive /nix/store/2dqrp07451rli83hx7gvqa25zfrsqaq6-terser-5.14.1.tgz
unpacking source archive /nix/store/bp6kn4i1yqhiilnb3qmc1schigs8mj27-commander-2.20.3.tgz
unpacking source archive /nix/store/y0wvfacirlsaxv0jw0cp1c60s1dsqhx0-timsort-0.3.0.tgz
unpacking source archive /nix/store/3c3gjhpj0f0w70n97c2q0b1s609mmjg0-tslib-2.4.0.tgz
unpacking source archive /nix/store/vv2c6nz34sxgzygd1ilp3j34mdg3925l-type-fest-0.20.2.tgz
unpacking source archive /nix/store/p0m5krywcgxi2c3mnmx9p1br6k27qzs4-utility-types-3.10.0.tgz
unpacking source archive /nix/store/9ilgqpij39y0whpqyj10rifmw49y656s-v8-compile-cache-2.3.0.tgz
unpacking source archive /nix/store/7fdd5vbzg96wmd33wh2v2g99chbfn1a0-weak-lru-cache-1.2.2.tgz
unpacking source archive /nix/store/j8k1ah5nxlv82gl4rllcbnwh4f39yj67-xxhash-wasm-0.4.2.tgz
unpacking source archive /nix/store/l42pkn94n696i8h088vw21n8xmrcij98-yaml-1.10.2.tgz
pinpointing versions of dependencies...
patching script interpreter paths in .
./parcel/lib/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/jyrilm9sgw2ay97gsfplqpg1kj3rhvjq-nodejs-14.20.0/bin/node"
./parcel/src/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/jyrilm9sgw2ay97gsfplqpg1kj3rhvjq-nodejs-14.20.0/bin/node"
./parcel/node_modules/svgo/bin/svgo: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/jyrilm9sgw2ay97gsfplqpg1kj3rhvjq-nodejs-14.20.0/bin/node"
./parcel/node_modules/@parcel/watcher/node_modules/node-addon-api/tools/conversion.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/jyrilm9sgw2ay97gsfplqpg1kj3rhvjq-nodejs-14.20.0/bin/node"
./parcel/node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/jyrilm9sgw2ay97gsfplqpg1kj3rhvjq-nodejs-14.20.0/bin/node"
./parcel/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/jyrilm9sgw2ay97gsfplqpg1kj3rhvjq-nodejs-14.20.0/bin/node"
./parcel/node_modules/detect-libc/bin/detect-libc.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/jyrilm9sgw2ay97gsfplqpg1kj3rhvjq-nodejs-14.20.0/bin/node"
./parcel/node_modules/node-gyp-build-optional-packages/optional.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/jyrilm9sgw2ay97gsfplqpg1kj3rhvjq-nodejs-14.20.0/bin/node"
./parcel/node_modules/node-gyp-build-optional-packages/build-test.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/jyrilm9sgw2ay97gsfplqpg1kj3rhvjq-nodejs-14.20.0/bin/node"
./parcel/node_modules/node-gyp-build-optional-packages/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/jyrilm9sgw2ay97gsfplqpg1kj3rhvjq-nodejs-14.20.0/bin/node"
./parcel/node_modules/node-gyp-build/optional.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/jyrilm9sgw2ay97gsfplqpg1kj3rhvjq-nodejs-14.20.0/bin/node"
./parcel/node_modules/node-gyp-build/build-test.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/jyrilm9sgw2ay97gsfplqpg1kj3rhvjq-nodejs-14.20.0/bin/node"
./parcel/node_modules/node-gyp-build/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/jyrilm9sgw2ay97gsfplqpg1kj3rhvjq-nodejs-14.20.0/bin/node"
./parcel/node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/jyrilm9sgw2ay97gsfplqpg1kj3rhvjq-nodejs-14.20.0/bin/node"
./parcel/node_modules/@swc/helpers/scripts/gen.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/lj2bdg618093ny9505d0nzzjdq0fwp8a-bash-5.1-p16/bin/bash"
./parcel/node_modules/@swc/helpers/scripts/generator.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/lj2bdg618093ny9505d0nzzjdq0fwp8a-bash-5.1-p16/bin/bash"
./parcel/node_modules/node-addon-api/tools/conversion.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/jyrilm9sgw2ay97gsfplqpg1kj3rhvjq-nodejs-14.20.0/bin/node"
./parcel/node_modules/msgpackr-extract/node_modules/node-gyp-build-optional-packages/optional.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/jyrilm9sgw2ay97gsfplqpg1kj3rhvjq-nodejs-14.20.0/bin/node"
./parcel/node_modules/msgpackr-extract/node_modules/node-gyp-build-optional-packages/build-test.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/jyrilm9sgw2ay97gsfplqpg1kj3rhvjq-nodejs-14.20.0/bin/node"
./parcel/node_modules/msgpackr-extract/node_modules/node-gyp-build-optional-packages/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/jyrilm9sgw2ay97gsfplqpg1kj3rhvjq-nodejs-14.20.0/bin/node"
./parcel/node_modules/terser/bin/uglifyjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/jyrilm9sgw2ay97gsfplqpg1kj3rhvjq-nodejs-14.20.0/bin/node"
./parcel/node_modules/terser/bin/terser: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/jyrilm9sgw2ay97gsfplqpg1kj3rhvjq-nodejs-14.20.0/bin/node"
No package-lock.json file found, reconstructing...
Adding metadata fields to: node_modules/@babel/code-frame/package.json
Adding metadata fields to: node_modules/@babel/helper-validator-identifier/package.json
Adding metadata fields to: node_modules/@babel/highlight/package.json
Adding metadata fields to: node_modules/@babel/highlight/node_modules/chalk/package.json
Adding metadata fields to: node_modules/@jridgewell/gen-mapping/package.json
Adding metadata fields to: node_modules/@jridgewell/resolve-uri/package.json
Adding metadata fields to: node_modules/@jridgewell/set-array/package.json
Adding metadata fields to: node_modules/@jridgewell/source-map/package.json
Adding metadata fields to: node_modules/@jridgewell/sourcemap-codec/package.json
Adding metadata fields to: node_modules/@jridgewell/trace-mapping/package.json
Adding metadata fields to: node_modules/@lezer/common/package.json
Adding metadata fields to: node_modules/@lezer/lr/package.json
Adding metadata fields to: node_modules/@lmdb/lmdb-darwin-arm64/package.json
Adding metadata fields to: node_modules/@lmdb/lmdb-darwin-x64/package.json
Adding metadata fields to: node_modules/@lmdb/lmdb-linux-arm/package.json
Adding metadata fields to: node_modules/@lmdb/lmdb-linux-arm64/package.json
Adding metadata fields to: node_modules/@lmdb/lmdb-linux-x64/package.json
Adding metadata fields to: node_modules/@lmdb/lmdb-win32-x64/package.json
Adding metadata fields to: node_modules/@mischnic/json-sourcemap/package.json
Adding metadata fields to: node_modules/@msgpackr-extract/msgpackr-extract-darwin-arm64/package.json
Adding metadata fields to: node_modules/@msgpackr-extract/msgpackr-extract-darwin-x64/package.json
Adding metadata fields to: node_modules/@msgpackr-extract/msgpackr-extract-linux-arm/package.json
Adding metadata fields to: node_modules/@msgpackr-extract/msgpackr-extract-linux-arm64/package.json
Adding metadata fields to: node_modules/@msgpackr-extract/msgpackr-extract-linux-x64/package.json
Adding metadata fields to: node_modules/@msgpackr-extract/msgpackr-extract-win32-x64/package.json
Adding metadata fields to: node_modules/@parcel/bundler-default/package.json
Adding metadata fields to: node_modules/@parcel/cache/package.json
Adding metadata fields to: node_modules/@parcel/codeframe/package.json
Adding metadata fields to: node_modules/@parcel/compressor-raw/package.json
Adding metadata fields to: node_modules/@parcel/config-default/package.json
Adding metadata fields to: node_modules/@parcel/core/package.json
Adding metadata fields to: node_modules/@parcel/css/package.json
Adding metadata fields to: node_modules/@parcel/css-darwin-arm64/package.json
Adding metadata fields to: node_modules/@parcel/css-darwin-x64/package.json
Adding metadata fields to: node_modules/@parcel/css-linux-arm-gnueabihf/package.json
Adding metadata fields to: node_modules/@parcel/css-linux-arm64-gnu/package.json
Adding metadata fields to: node_modules/@parcel/css-linux-arm64-musl/package.json
Adding metadata fields to: node_modules/@parcel/css-linux-x64-gnu/package.json
Adding metadata fields to: node_modules/@parcel/css-linux-x64-musl/package.json
Adding metadata fields to: node_modules/@parcel/css-win32-x64-msvc/package.json
Adding metadata fields to: node_modules/@parcel/diagnostic/package.json
Adding metadata fields to: node_modules/@parcel/events/package.json
Adding metadata fields to: node_modules/@parcel/fs/package.json
Adding metadata fields to: node_modules/@parcel/fs-search/package.json
Adding metadata fields to: node_modules/@parcel/graph/package.json
Adding metadata fields to: node_modules/@parcel/hash/package.json
Adding metadata fields to: node_modules/@parcel/logger/package.json
Adding metadata fields to: node_modules/@parcel/markdown-ansi/package.json
Adding metadata fields to: node_modules/@parcel/namer-default/package.json
Adding metadata fields to: node_modules/@parcel/node-resolver-core/package.json
Adding metadata fields to: node_modules/@parcel/optimizer-css/package.json
Adding metadata fields to: node_modules/@parcel/optimizer-htmlnano/package.json
Adding metadata fields to: node_modules/@parcel/optimizer-image/package.json
Adding metadata fields to: node_modules/@parcel/optimizer-svgo/package.json
Adding metadata fields to: node_modules/@parcel/optimizer-terser/package.json
Adding metadata fields to: node_modules/@parcel/package-manager/package.json
Adding metadata fields to: node_modules/@parcel/packager-css/package.json
Adding metadata fields to: node_modules/@parcel/packager-html/package.json
Adding metadata fields to: node_modules/@parcel/packager-js/package.json
Adding metadata fields to: node_modules/@parcel/packager-raw/package.json
Adding metadata fields to: node_modules/@parcel/packager-svg/package.json
Adding metadata fields to: node_modules/@parcel/plugin/package.json
Adding metadata fields to: node_modules/@parcel/reporter-cli/package.json
Adding metadata fields to: node_modules/@parcel/reporter-dev-server/package.json
Adding metadata fields to: node_modules/@parcel/resolver-default/package.json
Adding metadata fields to: node_modules/@parcel/runtime-browser-hmr/package.json
Adding metadata fields to: node_modules/@parcel/runtime-js/package.json
Adding metadata fields to: node_modules/@parcel/runtime-react-refresh/package.json
Adding metadata fields to: node_modules/@parcel/runtime-service-worker/package.json
Adding metadata fields to: node_modules/@parcel/source-map/package.json
Adding metadata fields to: node_modules/@parcel/transformer-babel/package.json
Adding metadata fields to: node_modules/@parcel/transformer-css/package.json
Adding metadata fields to: node_modules/@parcel/transformer-html/package.json
Adding metadata fields to: node_modules/@parcel/transformer-html/node_modules/posthtml-parser/package.json
Adding metadata fields to: node_modules/@parcel/transformer-image/package.json
Adding metadata fields to: node_modules/@parcel/transformer-js/package.json
Adding metadata fields to: node_modules/@parcel/transformer-json/package.json
Adding metadata fields to: node_modules/@parcel/transformer-postcss/package.json
Adding metadata fields to: node_modules/@parcel/transformer-posthtml/package.json
Adding metadata fields to: node_modules/@parcel/transformer-posthtml/node_modules/posthtml-parser/package.json
Adding metadata fields to: node_modules/@parcel/transformer-raw/package.json
Adding metadata fields to: node_modules/@parcel/transformer-react-refresh-wrap/package.json
Adding metadata fields to: node_modules/@parcel/transformer-svg/package.json
Adding metadata fields to: node_modules/@parcel/transformer-svg/node_modules/posthtml-parser/package.json
Adding metadata fields to: node_modules/@parcel/types/package.json
Adding metadata fields to: node_modules/@parcel/utils/package.json
Adding metadata fields to: node_modules/@parcel/watcher/package.json
Adding metadata fields to: node_modules/@parcel/watcher/node_modules/node-addon-api/package.json
Adding metadata fields to: node_modules/@parcel/workers/package.json
Adding metadata fields to: node_modules/@swc/helpers/package.json
Adding metadata fields to: node_modules/@trysound/sax/package.json
Adding metadata fields to: node_modules/@types/parse-json/package.json
Adding metadata fields to: node_modules/abortcontroller-polyfill/package.json
Adding metadata fields to: node_modules/acorn/package.json
Adding metadata fields to: node_modules/ansi-styles/package.json
Adding metadata fields to: node_modules/base-x/package.json
Adding metadata fields to: node_modules/boolbase/package.json
Adding metadata fields to: node_modules/browserslist/package.json
Adding metadata fields to: node_modules/buffer-from/package.json
Adding metadata fields to: node_modules/callsites/package.json
Adding metadata fields to: node_modules/caniuse-lite/package.json
Adding metadata fields to: node_modules/chalk/package.json
Adding metadata fields to: node_modules/chalk/node_modules/ansi-styles/package.json
Adding metadata fields to: node_modules/chalk/node_modules/color-convert/package.json
Adding metadata fields to: node_modules/chalk/node_modules/color-name/package.json
Adding metadata fields to: node_modules/chalk/node_modules/has-flag/package.json
Adding metadata fields to: node_modules/chalk/node_modules/supports-color/package.json
Adding metadata fields to: node_modules/chrome-trace-event/package.json
Adding metadata fields to: node_modules/clone/package.json
Adding metadata fields to: node_modules/color-convert/package.json
Adding metadata fields to: node_modules/color-name/package.json
Adding metadata fields to: node_modules/commander/package.json
Adding metadata fields to: node_modules/cosmiconfig/package.json
Adding metadata fields to: node_modules/css-select/package.json
Adding metadata fields to: node_modules/css-tree/package.json
Adding metadata fields to: node_modules/css-what/package.json
Adding metadata fields to: node_modules/csso/package.json
Adding metadata fields to: node_modules/detect-libc/package.json
Adding metadata fields to: node_modules/dom-serializer/package.json
Adding metadata fields to: node_modules/dom-serializer/node_modules/entities/package.json
Adding metadata fields to: node_modules/domelementtype/package.json
Adding metadata fields to: node_modules/domhandler/package.json
Adding metadata fields to: node_modules/domutils/package.json
Adding metadata fields to: node_modules/dotenv/package.json
Adding metadata fields to: node_modules/dotenv-expand/package.json
Adding metadata fields to: node_modules/electron-to-chromium/package.json
Adding metadata fields to: node_modules/entities/package.json
Adding metadata fields to: node_modules/error-ex/package.json
Adding metadata fields to: node_modules/escalade/package.json
Adding metadata fields to: node_modules/escape-string-regexp/package.json
Adding metadata fields to: node_modules/get-port/package.json
Adding metadata fields to: node_modules/globals/package.json
Adding metadata fields to: node_modules/has-flag/package.json
Adding metadata fields to: node_modules/htmlnano/package.json
Adding metadata fields to: node_modules/htmlparser2/package.json
Adding metadata fields to: node_modules/import-fresh/package.json
Adding metadata fields to: node_modules/is-arrayish/package.json
Adding metadata fields to: node_modules/is-json/package.json
Adding metadata fields to: node_modules/js-tokens/package.json
Adding metadata fields to: node_modules/json-parse-even-better-errors/package.json
Adding metadata fields to: node_modules/json5/package.json
Adding metadata fields to: node_modules/lines-and-columns/package.json
Adding metadata fields to: node_modules/lmdb/package.json
Adding metadata fields to: node_modules/mdn-data/package.json
Adding metadata fields to: node_modules/msgpackr/package.json
Adding metadata fields to: node_modules/msgpackr-extract/package.json
Adding metadata fields to: node_modules/msgpackr-extract/node_modules/node-gyp-build-optional-packages/package.json
Adding metadata fields to: node_modules/node-addon-api/package.json
Adding metadata fields to: node_modules/node-gyp-build/package.json
Adding metadata fields to: node_modules/node-gyp-build-optional-packages/package.json
Adding metadata fields to: node_modules/node-releases/package.json
Adding metadata fields to: node_modules/nth-check/package.json
Adding metadata fields to: node_modules/nullthrows/package.json
Adding metadata fields to: node_modules/ordered-binary/package.json
Adding metadata fields to: node_modules/parent-module/package.json
Adding metadata fields to: node_modules/parse-json/package.json
Adding metadata fields to: node_modules/path-type/package.json
Adding metadata fields to: node_modules/picocolors/package.json
Adding metadata fields to: node_modules/postcss-value-parser/package.json
Adding metadata fields to: node_modules/posthtml/package.json
Adding metadata fields to: node_modules/posthtml-parser/package.json
Adding metadata fields to: node_modules/posthtml-render/package.json
Adding metadata fields to: node_modules/react-error-overlay/package.json
Adding metadata fields to: node_modules/react-refresh/package.json
Adding metadata fields to: node_modules/regenerator-runtime/package.json
Adding metadata fields to: node_modules/resolve-from/package.json
Adding metadata fields to: node_modules/safe-buffer/package.json
Adding metadata fields to: node_modules/semver/package.json
Adding metadata fields to: node_modules/source-map/package.json
Adding metadata fields to: node_modules/source-map-support/package.json
Adding metadata fields to: node_modules/stable/package.json
Adding metadata fields to: node_modules/supports-color/package.json
Adding metadata fields to: node_modules/svgo/package.json
Adding metadata fields to: node_modules/term-size/package.json
Adding metadata fields to: node_modules/terser/package.json
Adding metadata fields to: node_modules/terser/node_modules/commander/package.json
Adding metadata fields to: node_modules/timsort/package.json
Adding metadata fields to: node_modules/tslib/package.json
Adding metadata fields to: node_modules/type-fest/package.json
Adding metadata fields to: node_modules/utility-types/package.json
Adding metadata fields to: node_modules/v8-compile-cache/package.json
Adding metadata fields to: node_modules/weak-lru-cache/package.json
Adding metadata fields to: node_modules/xxhash-wasm/package.json
Adding metadata fields to: node_modules/yaml/package.json

> @parcel/watcher@2.0.5 install /nix/store/2qb5da20qqchh53zjcaxbr3x0xx98xjm-parcel-2.6.1/lib/node_modules/parcel/node_modules/@parcel/watcher
> node-gyp-build


> lmdb@2.5.2 install /nix/store/2qb5da20qqchh53zjcaxbr3x0xx98xjm-parcel-2.6.1/lib/node_modules/parcel/node_modules/lmdb
> node-gyp-build-optional-packages

sh: line 1: node-gyp-build-optional-packages: command not found
npm ERR! code ELIFECYCLE
npm ERR! syscall spawn
npm ERR! file sh
npm ERR! errno ENOENT
npm ERR! lmdb@2.5.2 install: `node-gyp-build-optional-packages`
npm ERR! spawn ENOENT
npm ERR! 
npm ERR! Failed at the lmdb@2.5.2 install script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.

npm ERR! A complete log of this run can be found in:
npm ERR!     /build/.npm/_logs/2022-08-02T20_01_45_195Z-debug.log
```
