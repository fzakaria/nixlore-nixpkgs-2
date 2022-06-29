From: "lvitaly" <lvitaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fails to build Parcel on macOS (nodePackages.parcel)
Date: Wed, 29 Jun 2022 23:00:04 +0000
Message-ID: <179640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179640
X-GitHub-Login: lvitaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`nix-shell` fails to start with Parcel (https://github.com/parcel-bundler/parcel) on macOS.
```console
> msgpackr-extract@1.1.4 install /nix/store/wv6z2ahhcn7gjr1k5a7jqjzxmn2dk14w-parcel-2.5.0/lib/node_modules/parcel/node_modules/msgpackr-extract
> node-gyp-build-optional-packages

sh: line 1: node-gyp-build-optional-packages: command not found
npm ERR! code ELIFECYCLE
npm ERR! syscall spawn
npm ERR! file sh
npm ERR! errno ENOENT
npm ERR! msgpackr-extract@1.1.4 install: `node-gyp-build-optional-packages`
npm ERR! spawn ENOENT
npm ERR!
npm ERR! Failed at the msgpackr-extract@1.1.4 install script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.

npm ERR! A complete log of this run can be found in:
npm ERR!     /private/tmp/nix-build-parcel-2.5.0.drv-0/.npm/_logs/2022-06-29T22_45_00_856Z-debug.log

error: builder for '/nix/store/9jzs2d3s6vgpnqgz5y7mm6f2wvximz5h-parcel-2.5.0.drv' failed with exit code 1;
       last 10 log lines:
       > npm ERR! errno ENOENT
       > npm ERR! msgpackr-extract@1.1.4 install: `node-gyp-build-optional-packages`
       > npm ERR! spawn ENOENT
       > npm ERR!
       > npm ERR! Failed at the msgpackr-extract@1.1.4 install script.
       > npm ERR! This is probably not a problem with npm. There is likely additional logging output above.
       >
       > npm ERR! A complete log of this run can be found in:
       > npm ERR!     /private/tmp/nix-build-parcel-2.5.0.drv-0/.npm/_logs/2022-06-29T22_45_00_856Z-debug.log
       >
       For full logs, run 'nix log /nix/store/9jzs2d3s6vgpnqgz5y7mm6f2wvximz5h-parcel-2.5.0.drv'.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `nix-shell -p nodePackages.parcel`

### Expected behavior
`nix-shell -p nodePackages.parcel` should run without errors and `parcel` cli should be accessible in a shell.

### Additional context
Check the full log here
```console
this derivation will be built:
  /nix/store/9jzs2d3s6vgpnqgz5y7mm6f2wvximz5h-parcel-2.5.0.drv
building '/nix/store/9jzs2d3s6vgpnqgz5y7mm6f2wvximz5h-parcel-2.5.0.drv'...
unpacking sources
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
installing
unpacking source archive /nix/store/ifcw6irsm270vs4gp99m5lk5byf3vi0q-parcel-2.5.0.tgz
unpacking source archive /nix/store/40g38ih85kvaxr7spx7hgjic8skbr2g9-code-frame-7.16.7.tgz
unpacking source archive /nix/store/waypzlk593khc08m0yrvah4y0rzkcvd3-helper-validator-identifier-7.16.7.tgz
unpacking source archive /nix/store/3bfbqb8ncl93nfiawksdr8kyg28dqrwx-highlight-7.17.12.tgz
unpacking source archive /nix/store/pxw9nmkd3jyx7sdbkwd509i2y1sq4hsg-chalk-2.4.2.tgz
unpacking source archive /nix/store/qm9b6yyc4h9d5nazs1chxln4nbyxllki-common-0.15.12.tgz
unpacking source archive /nix/store/k3i6mvkn0gpxr6pc1hd0aw7ibciqi3mc-lr-0.15.8.tgz
unpacking source archive /nix/store/v3pixmfw876f8vmis2mzi40lvjby6xwh-json-sourcemap-0.1.0.tgz
unpacking source archive /nix/store/8fj4q931zkwqhm3xmhfri9vjdc10idaf-bundler-default-2.5.0.tgz
unpacking source archive /nix/store/n9rx22bd5giicmmdz272zxx406c2nhdj-cache-2.5.0.tgz
unpacking source archive /nix/store/f98f0m3d8gb0ygw483pi2qkp8h8c60q8-codeframe-2.5.0.tgz
unpacking source archive /nix/store/il6gvh1irlqd2vhmj5zmcqx2xvqxbk2v-compressor-raw-2.5.0.tgz
unpacking source archive /nix/store/5v8k8bwj4jk0fk2xf0x97s3xnxykgv0q-config-default-2.5.0.tgz
unpacking source archive /nix/store/9bh19bk8l0ka9gxvzqfj8kcngly16y4i-core-2.5.0.tgz
unpacking source archive /nix/store/r049v4h8349g4zmaax4g528584xij6qy-css-1.8.3.tgz
unpacking source archive /nix/store/kck7ic26cibbjzj059499903kafsnm8w-css-darwin-arm64-1.8.3.tgz
unpacking source archive /nix/store/pc4a18n5sjvpc7gghf6s5fc6qsll8yb8-css-darwin-x64-1.8.3.tgz
unpacking source archive /nix/store/w1cp7npx0fgj492xk0x25b2p4v85jjfn-css-linux-arm-gnueabihf-1.8.3.tgz
unpacking source archive /nix/store/hv60qaay3zilk1dyv410h5lbsr80s2ja-css-linux-arm64-gnu-1.8.3.tgz
unpacking source archive /nix/store/vm6bmc5vlsdy3s4c9lv3sdrkyz5ycw6x-css-linux-arm64-musl-1.8.3.tgz
unpacking source archive /nix/store/7y88nq95ycnd7awhr59flafnv3hf7vfv-css-linux-x64-gnu-1.8.3.tgz
unpacking source archive /nix/store/pzxsqb4vyrw2g5pwkyp4ql34irrzsf2g-css-linux-x64-musl-1.8.3.tgz
unpacking source archive /nix/store/8is0v7icx48xc5zipxgqjj8vpv3bmm10-css-win32-x64-msvc-1.8.3.tgz
unpacking source archive /nix/store/6yclsya80fz466gm093kf8kl86y4z8xv-diagnostic-2.5.0.tgz
unpacking source archive /nix/store/457nzbw5plksyvk2iikq56xl37zg4nbn-events-2.5.0.tgz
unpacking source archive /nix/store/9spmmg16hdqqwj0q85v20vmp73fc6fr6-fs-2.5.0.tgz
unpacking source archive /nix/store/zmw53azvd06mc8nx4bv0ccm7a9bfih82-fs-search-2.5.0.tgz
unpacking source archive /nix/store/fsi4ddyj882wz977pbjqa9lqb3l4mdy3-graph-2.5.0.tgz
unpacking source archive /nix/store/0c4dq96s9pl5jhzf2wz7agw0d6frzqn1-hash-2.5.0.tgz
unpacking source archive /nix/store/82kr0waqssh8v0akndam9kzd54n0xc1p-logger-2.5.0.tgz
unpacking source archive /nix/store/izy8j7l9bmqhjms2c2b242qwryydklri-markdown-ansi-2.5.0.tgz
unpacking source archive /nix/store/vw062dniflkvfkh9jjsb3xd7rrb8xscx-namer-default-2.5.0.tgz
unpacking source archive /nix/store/qsvpy8kcph4zncjgblzw849svp76i6g9-node-resolver-core-2.5.0.tgz
unpacking source archive /nix/store/564mxxh9nk5k3y89npjfdxygk1ls2fy2-optimizer-css-2.5.0.tgz
unpacking source archive /nix/store/11n721g9h2gj9daddmz99qdkdk0mv6a0-optimizer-htmlnano-2.5.0.tgz
unpacking source archive /nix/store/94i8jwpsfd2w1fzz1sy7b4kqmnpgkihf-optimizer-image-2.5.0.tgz
unpacking source archive /nix/store/yik9c5a6pvqaz09a0q4k6xfbhwqim5z4-optimizer-svgo-2.5.0.tgz
unpacking source archive /nix/store/v2bwdbsi6w4pv9ix8zw542kg39gjbm4y-optimizer-terser-2.5.0.tgz
unpacking source archive /nix/store/ddm1bkrgdll45a7y1pil1niq35yzvg3s-package-manager-2.5.0.tgz
unpacking source archive /nix/store/00hyyv44wx9cnvzp2dss7nsvdqfxy7kg-packager-css-2.5.0.tgz
unpacking source archive /nix/store/dsrc60y84zqrlijvp4r16ml5b7wvn8b2-packager-html-2.5.0.tgz
unpacking source archive /nix/store/dd9gsz4i0gcrpjkj6wy48rdysli7xrmz-packager-js-2.5.0.tgz
unpacking source archive /nix/store/421yq8c7r35g65qm4j66p1571in2rb7i-packager-raw-2.5.0.tgz
unpacking source archive /nix/store/01dpw97xs39r9z7363dd0yrx0mi7s4nn-packager-svg-2.5.0.tgz
unpacking source archive /nix/store/8d802dywpfyi5kc87jpjnzk85v7j9bxs-plugin-2.5.0.tgz
unpacking source archive /nix/store/nw2w9v7lk39fi1vc6v0n3fnifh1mqrvc-reporter-cli-2.5.0.tgz
unpacking source archive /nix/store/vm2bv0m73mismbd52ahlgcs9h4agmqp8-reporter-dev-server-2.5.0.tgz
unpacking source archive /nix/store/6m4chljdz078l7avdbp5vsvg62ky0k4r-resolver-default-2.5.0.tgz
unpacking source archive /nix/store/878j5z6vsp0wc452vp6rzjdi45byi1d8-runtime-browser-hmr-2.5.0.tgz
unpacking source archive /nix/store/c1ripjsgpxrp6nz59ivbwlzk744dasj3-runtime-js-2.5.0.tgz
unpacking source archive /nix/store/14i2ncj1ywb3byyffvcydr8cjrx4l8qn-runtime-react-refresh-2.5.0.tgz
unpacking source archive /nix/store/mjc96c032119wrfl419qkq3n1ql5qin1-runtime-service-worker-2.5.0.tgz
unpacking source archive /nix/store/fi4bvscmdxk8cqm2bn00fpj6kc0l4n2i-source-map-2.0.2.tgz
unpacking source archive /nix/store/48vc55s3q9lxczx5d2kin455qxhxidr5-transformer-babel-2.5.0.tgz
unpacking source archive /nix/store/f3cxz72xjvl77vkby1fsjnlkjaqzvkzp-transformer-css-2.5.0.tgz
unpacking source archive /nix/store/jd09nzxqjks50wab7wrbny0jpx925jmw-transformer-html-2.5.0.tgz
unpacking source archive /nix/store/hw6573kfvnfniwf1f23pz58xgjfkn4xm-posthtml-parser-0.10.2.tgz
unpacking source archive /nix/store/75j7ppz2ah6dkr77dp80p122lwf9nfcj-transformer-image-2.5.0.tgz
unpacking source archive /nix/store/qdb78p9fswb7r294kvyzq0zq6b7pd0rj-transformer-js-2.5.0.tgz
unpacking source archive /nix/store/jybjh8mgpsl4q81zaadi1bcm02hw89b9-transformer-json-2.5.0.tgz
unpacking source archive /nix/store/mpzkx9kkcbwxqzjj29bg7j71nngcy8yn-transformer-postcss-2.5.0.tgz
unpacking source archive /nix/store/rlwix39wczns7mfajxzidhzlqkbl41qg-transformer-posthtml-2.5.0.tgz
unpacking source archive /nix/store/hw6573kfvnfniwf1f23pz58xgjfkn4xm-posthtml-parser-0.10.2.tgz
unpacking source archive /nix/store/bplg6sd8qcvz2nca825r6qsjlincd3h9-transformer-raw-2.5.0.tgz
unpacking source archive /nix/store/izv275gq66kaa9f10hzzjpd45yn06pzm-transformer-react-refresh-wrap-2.5.0.tgz
unpacking source archive /nix/store/b5w5dmaymq54158imyihz0vk9760wcrk-transformer-svg-2.5.0.tgz
unpacking source archive /nix/store/hw6573kfvnfniwf1f23pz58xgjfkn4xm-posthtml-parser-0.10.2.tgz
unpacking source archive /nix/store/7paqfvzzdzqpq6jp1gswqh69ps4020vc-types-2.5.0.tgz
unpacking source archive /nix/store/nfm8gjrsfxrsiv2rfff0ysrq820yjpd0-utils-2.5.0.tgz
unpacking source archive /nix/store/xv0616jnsfh8mdyn9y165fzlw0ndkp61-watcher-2.0.5.tgz
unpacking source archive /nix/store/jd9swjsp3hwbvr0mkfn6mx3igdfkisj9-workers-2.5.0.tgz
unpacking source archive /nix/store/wvlldga7ac1ay251kkh3dr7dz8f9vfa7-helpers-0.3.13.tgz
unpacking source archive /nix/store/9pcjh8k8818my4gm1fydpkbcalgy1gfb-sax-0.2.0.tgz
unpacking source archive /nix/store/k6ryqlyxkpwrb1lv0pq3lxm50pz0lj2h-parse-json-4.0.0.tgz
unpacking source archive /nix/store/8w1a883dd2z2p7ssvfr1laz2ngpl8lrk-abortcontroller-polyfill-1.7.3.tgz
unpacking source archive /nix/store/84d4pl0hij79la6ap9ic0zzrc4f9pqvq-acorn-8.7.1.tgz
unpacking source archive /nix/store/03kmg89247yjd52b2c4jhsm37rs703rn-ansi-styles-3.2.1.tgz
unpacking source archive /nix/store/hryk033sidbjxnibmas3x1946d0hr0xk-base-x-3.0.9.tgz
unpacking source archive /nix/store/ykmnh8kpr4ca92hk9zvfaflqwzfrlxd6-boolbase-1.0.0.tgz
unpacking source archive /nix/store/5vdap6i09dw30asrmxbxsciy084d8r8f-browserslist-4.20.3.tgz
unpacking source archive /nix/store/0rkyy82q1xafhiai3frdxn08wj3j1n3w-buffer-from-1.1.2.tgz
unpacking source archive /nix/store/41r45k4q2nzdlc50sc1slnl4ybv6mmr7-callsites-3.1.0.tgz
unpacking source archive /nix/store/vadig1n29gb7diblgj44ak747sb4j0h7-caniuse-lite-1.0.30001341.tgz
unpacking source archive /nix/store/d23kj8clmzy76jsy5vrhs81gc4pnalas-chalk-4.1.2.tgz
unpacking source archive /nix/store/75fzpbkc8vr0k07vm1s2w7jbdkzhbg15-ansi-styles-4.3.0.tgz
unpacking source archive /nix/store/x60243664ibqmb5bnx5w0rsl7xbpf1rg-color-convert-2.0.1.tgz
unpacking source archive /nix/store/j61m49spvhshpil9z2qkjws4s2l4d2q3-color-name-1.1.4.tgz
unpacking source archive /nix/store/rdryr4bffc2pn4d216mignqwrxmlz49c-has-flag-4.0.0.tgz
unpacking source archive /nix/store/qcc93wmykn6q890myaxfjahb8qr516k4-supports-color-7.2.0.tgz
unpacking source archive /nix/store/adycpl55q1j8j1k970cwsx0fir31fipc-chrome-trace-event-1.0.3.tgz
unpacking source archive /nix/store/dlij8dsica43wd37q171pm8in2pc5971-clone-2.1.2.tgz
unpacking source archive /nix/store/5hkvvgzr3vmwq1c8fsdhbabnyymk0gds-color-convert-1.9.3.tgz
unpacking source archive /nix/store/2jnhbp500dvwr0r6017s4zxs8l368sfl-color-name-1.1.3.tgz
unpacking source archive /nix/store/i837601rviy35z125aghdz94abnd92h2-commander-7.2.0.tgz
unpacking source archive /nix/store/9qi9fz9pk8qixvwbl6dk4jharwi3kfyg-cosmiconfig-7.0.1.tgz
unpacking source archive /nix/store/4z9rqi143z2kr316qlixwc9id0gmkp16-css-select-4.3.0.tgz
unpacking source archive /nix/store/iiha3bs8878gahrs88i4ar0cz8bknyw7-css-tree-1.1.3.tgz
unpacking source archive /nix/store/cdvz76cba5hgs5zlizxgmn5q6ci9jfif-css-what-6.1.0.tgz
unpacking source archive /nix/store/0rdlfxq56pm3s8iwv5n1bm6n8k87q3r7-csso-4.2.0.tgz
unpacking source archive /nix/store/bn3v2kbdbz2q8bpnqi114vjx5q80sfdn-detect-libc-1.0.3.tgz
unpacking source archive /nix/store/fii02rii1lh5y51h9m3yimsp1sls0xwi-dom-serializer-1.4.1.tgz
unpacking source archive /nix/store/38l1s0lmds45b29yz45rg03q3k1b0cc3-entities-2.2.0.tgz
unpacking source archive /nix/store/mh2cklgw63kmfvjmbfjkd3907k64sxm6-domelementtype-2.3.0.tgz
unpacking source archive /nix/store/8c5lxdjvhwlsrliml1m6flfjbrcfm0jd-domhandler-4.3.1.tgz
unpacking source archive /nix/store/xj921rlpys8qkj2inm8w40mjvsmqwy4a-domutils-2.8.0.tgz
unpacking source archive /nix/store/hlbqx92pl48gx6a6lqxrgfwsmbck8c87-dotenv-7.0.0.tgz
unpacking source archive /nix/store/ka51q8ciid89pk2qpissnki898xsv4ka-dotenv-expand-5.1.0.tgz
unpacking source archive /nix/store/iss2fbws94slcrc9x04090c8fpx8aanz-electron-to-chromium-1.4.137.tgz
unpacking source archive /nix/store/vy8h85h7v90wsnihhf3h1a4j6dyxn6rw-entities-3.0.1.tgz
unpacking source archive /nix/store/46h8g806fa1cmq8slhl0h6xjppnhj5px-error-ex-1.3.2.tgz
unpacking source archive /nix/store/ciiwsh2km0sfipm7rjilck2bkd64hgw8-escalade-3.1.1.tgz
unpacking source archive /nix/store/xfirwlc3qbp3437fsdlqy7j1nyjg68ab-escape-string-regexp-1.0.5.tgz
unpacking source archive /nix/store/ariwpl9ww9bd9mh2ljlpj937qgmk7499-get-port-4.2.0.tgz
unpacking source archive /nix/store/57brql44rkp12f7b65jhnm00cwsa12pf-globals-13.15.0.tgz
unpacking source archive /nix/store/yl7c2kh37v2c7vw8hmiiglgjh5pg770d-has-flag-3.0.0.tgz
unpacking source archive /nix/store/mf9vxpj4cgd6hgbkdwy7y5rwvnxmf6jh-htmlnano-2.0.2.tgz
unpacking source archive /nix/store/iavw4bkbjf2bbvp60jbjbv49md2rs8zz-htmlparser2-7.2.0.tgz
unpacking source archive /nix/store/6ic5l6r1c60k261ggsphhpqxdn6fpspl-import-fresh-3.3.0.tgz
unpacking source archive /nix/store/wimyakyx7gy702rq4ybd8i3mzwh30i0p-is-arrayish-0.2.1.tgz
unpacking source archive /nix/store/bp7g9mryq5jkhpy2l3ysnvr5r03bz11c-is-json-2.0.1.tgz
unpacking source archive /nix/store/2c0mshsly9wj7b8a5fw96a3j8xm8m0yh-js-tokens-4.0.0.tgz
unpacking source archive /nix/store/m59zskmiy0rdqi7vzi45sjmimv33hlyv-json-parse-even-better-errors-2.3.1.tgz
unpacking source archive /nix/store/yb8zi1cndcl142pk32g5g329y3rvhz7v-json5-2.2.1.tgz
unpacking source archive /nix/store/ql731kn7b778q1fpckr3zxkk9m8wgc0y-lines-and-columns-1.2.4.tgz
unpacking source archive /nix/store/hnavcvak8640k8nywwp70dsscz1w86b6-lmdb-2.2.4.tgz
unpacking source archive /nix/store/69rand3zbzr6zjj0fc9kpihwr8rg09xd-lodash.sortby-4.7.0.tgz
unpacking source archive /nix/store/7rwvnbx7sadsv80s6mi3v7jfvf11yl7j-mdn-data-2.0.14.tgz
unpacking source archive /nix/store/igj0sl2f5144mvgy333ifdazj8b2p2ax-msgpackr-1.5.7.tgz
unpacking source archive /nix/store/mb01hqrlm1sgcg85f89zcrp0j3dimbz8-msgpackr-extract-1.1.4.tgz
unpacking source archive /nix/store/99qqgvc0j36px0yq5gils6yr71b24w9c-msgpackr-extract-darwin-arm64-1.1.0.tgz
unpacking source archive /nix/store/b1f5kz5pvg7k3b3h3lga9kmzgsag6x16-msgpackr-extract-darwin-x64-1.1.0.tgz
unpacking source archive /nix/store/vgl2gv0c0bdwh9sggmr0vqpi407yldcw-msgpackr-extract-linux-arm-1.1.0.tgz
unpacking source archive /nix/store/35pkmk1h9lgm0q3x7a89lxy25md26d8b-msgpackr-extract-linux-arm64-1.1.0.tgz
unpacking source archive /nix/store/hnhywlw3mp56dlk8vzkzs11h9djlx0a3-msgpackr-extract-linux-x64-1.1.0.tgz
unpacking source archive /nix/store/bag8b98iv8qy96p2d1w3bsflfbiybgzl-msgpackr-extract-win32-x64-1.1.0.tgz
unpacking source archive /nix/store/x9hpybvnh47fl8r0qcb1vwbdh6a0l0m6-nan-2.15.0.tgz
unpacking source archive /nix/store/dgnc65idrf9468grlx8pr9nrd9yi5zs1-node-addon-api-3.2.1.tgz
unpacking source archive /nix/store/k1368ss5s8hcdlfa07cy45hkjql1x5wy-node-gyp-build-4.4.0.tgz
unpacking source archive /nix/store/79nxbpawwg22l0ip4l28vmq6g47s19gv-node-gyp-build-optional-packages-4.3.2.tgz
unpacking source archive /nix/store/anvmh5a17y9rqps0z81g5pr29lj07kdi-node-releases-2.0.4.tgz
unpacking source archive /nix/store/g4sy5f76sxnfwcffvahg5mh5m89r5h35-nth-check-2.0.1.tgz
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
unpacking source archive /nix/store/z2miz6wmxdh97qw3z88d352rg11lzgf7-punycode-2.1.1.tgz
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
unpacking source archive /nix/store/8shsijymjvpx8gw4skpkgg9s6xzkxgsx-terser-5.13.1.tgz
unpacking source archive /nix/store/bp6kn4i1yqhiilnb3qmc1schigs8mj27-commander-2.20.3.tgz
unpacking source archive /nix/store/gz439d8bgbpjbkfs43mbhz9z5xs6hqmm-source-map-0.8.0-beta.0.tgz
unpacking source archive /nix/store/lsznlx9c2kb39k9nwdmiha20bmlkjznh-timsort-0.3.0.tgz
unpacking source archive /nix/store/3c397hr8gi6z92mkd7kdnvr9yq2wvm5g-tr46-1.0.1.tgz
unpacking source archive /nix/store/3c3gjhpj0f0w70n97c2q0b1s609mmjg0-tslib-2.4.0.tgz
unpacking source archive /nix/store/vv2c6nz34sxgzygd1ilp3j34mdg3925l-type-fest-0.20.2.tgz
unpacking source archive /nix/store/p0m5krywcgxi2c3mnmx9p1br6k27qzs4-utility-types-3.10.0.tgz
unpacking source archive /nix/store/9ilgqpij39y0whpqyj10rifmw49y656s-v8-compile-cache-2.3.0.tgz
unpacking source archive /nix/store/7fdd5vbzg96wmd33wh2v2g99chbfn1a0-weak-lru-cache-1.2.2.tgz
unpacking source archive /nix/store/css6sh425hqnly4v8s585ap8l16xapns-webidl-conversions-4.0.2.tgz
unpacking source archive /nix/store/5rw3z2y66lg94dywchyz5cjdy2wqf96b-whatwg-url-7.1.0.tgz
unpacking source archive /nix/store/j8k1ah5nxlv82gl4rllcbnwh4f39yj67-xxhash-wasm-0.4.2.tgz
unpacking source archive /nix/store/l42pkn94n696i8h088vw21n8xmrcij98-yaml-1.10.2.tgz
pinpointing versions of dependencies...
patching script interpreter paths in .
./parcel/node_modules/node-gyp-build/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/dd5ybdvyjd462x5qhwqcjzcqzk29rpal-nodejs-14.19.3/bin/node"
./parcel/node_modules/node-gyp-build/build-test.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/dd5ybdvyjd462x5qhwqcjzcqzk29rpal-nodejs-14.19.3/bin/node"
./parcel/node_modules/node-gyp-build/optional.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/dd5ybdvyjd462x5qhwqcjzcqzk29rpal-nodejs-14.19.3/bin/node"
./parcel/node_modules/browserslist/cli.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/dd5ybdvyjd462x5qhwqcjzcqzk29rpal-nodejs-14.19.3/bin/node"
./parcel/node_modules/node-addon-api/tools/conversion.js: interpreter directive changed from "#! /usr/bin/env node" to "/nix/store/dd5ybdvyjd462x5qhwqcjzcqzk29rpal-nodejs-14.19.3/bin/node"
./parcel/node_modules/detect-libc/bin/detect-libc.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/dd5ybdvyjd462x5qhwqcjzcqzk29rpal-nodejs-14.19.3/bin/node"
./parcel/node_modules/acorn/bin/acorn: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/dd5ybdvyjd462x5qhwqcjzcqzk29rpal-nodejs-14.19.3/bin/node"
./parcel/node_modules/nan/tools/1to2.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/dd5ybdvyjd462x5qhwqcjzcqzk29rpal-nodejs-14.19.3/bin/node"
./parcel/node_modules/@swc/helpers/scripts/generator.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/xksljrjzgx6qc6xvv2gz81vg27xf3rki-bash-5.1-p16/bin/bash"
./parcel/node_modules/@swc/helpers/scripts/gen.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/xksljrjzgx6qc6xvv2gz81vg27xf3rki-bash-5.1-p16/bin/bash"
./parcel/node_modules/svgo/bin/svgo: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/dd5ybdvyjd462x5qhwqcjzcqzk29rpal-nodejs-14.19.3/bin/node"
./parcel/node_modules/node-gyp-build-optional-packages/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/dd5ybdvyjd462x5qhwqcjzcqzk29rpal-nodejs-14.19.3/bin/node"
./parcel/node_modules/node-gyp-build-optional-packages/build-test.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/dd5ybdvyjd462x5qhwqcjzcqzk29rpal-nodejs-14.19.3/bin/node"
./parcel/node_modules/node-gyp-build-optional-packages/optional.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/dd5ybdvyjd462x5qhwqcjzcqzk29rpal-nodejs-14.19.3/bin/node"
./parcel/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/dd5ybdvyjd462x5qhwqcjzcqzk29rpal-nodejs-14.19.3/bin/node"
./parcel/node_modules/terser/bin/uglifyjs: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/dd5ybdvyjd462x5qhwqcjzcqzk29rpal-nodejs-14.19.3/bin/node"
./parcel/node_modules/terser/bin/terser: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/dd5ybdvyjd462x5qhwqcjzcqzk29rpal-nodejs-14.19.3/bin/node"
./parcel/lib/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/dd5ybdvyjd462x5qhwqcjzcqzk29rpal-nodejs-14.19.3/bin/node"
./parcel/src/bin.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/dd5ybdvyjd462x5qhwqcjzcqzk29rpal-nodejs-14.19.3/bin/node"
No package-lock.json file found, reconstructing...
Adding metadata fields to: node_modules/@babel/code-frame/package.json
Adding metadata fields to: node_modules/@babel/helper-validator-identifier/package.json
Adding metadata fields to: node_modules/@babel/highlight/package.json
Adding metadata fields to: node_modules/@babel/highlight/node_modules/chalk/package.json
Adding metadata fields to: node_modules/@lezer/common/package.json
Adding metadata fields to: node_modules/@lezer/lr/package.json
Adding metadata fields to: node_modules/@mischnic/json-sourcemap/package.json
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
Adding metadata fields to: node_modules/lodash.sortby/package.json
Adding metadata fields to: node_modules/mdn-data/package.json
Adding metadata fields to: node_modules/msgpackr/package.json
Adding metadata fields to: node_modules/msgpackr-extract/package.json
Adding metadata fields to: node_modules/msgpackr-extract-darwin-arm64/package.json
Adding metadata fields to: node_modules/msgpackr-extract-darwin-x64/package.json
Adding metadata fields to: node_modules/msgpackr-extract-linux-arm/package.json
Adding metadata fields to: node_modules/msgpackr-extract-linux-arm64/package.json
Adding metadata fields to: node_modules/msgpackr-extract-linux-x64/package.json
Adding metadata fields to: node_modules/msgpackr-extract-win32-x64/package.json
Adding metadata fields to: node_modules/nan/package.json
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
Adding metadata fields to: node_modules/punycode/package.json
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
Adding metadata fields to: node_modules/terser/node_modules/source-map/package.json
Adding metadata fields to: node_modules/timsort/package.json
Adding metadata fields to: node_modules/tr46/package.json
Adding metadata fields to: node_modules/tslib/package.json
Adding metadata fields to: node_modules/type-fest/package.json
Adding metadata fields to: node_modules/utility-types/package.json
Adding metadata fields to: node_modules/v8-compile-cache/package.json
Adding metadata fields to: node_modules/weak-lru-cache/package.json
Adding metadata fields to: node_modules/webidl-conversions/package.json
Adding metadata fields to: node_modules/whatwg-url/package.json
Adding metadata fields to: node_modules/xxhash-wasm/package.json
Adding metadata fields to: node_modules/yaml/package.json

> @parcel/watcher@2.0.5 install /nix/store/wv6z2ahhcn7gjr1k5a7jqjzxmn2dk14w-parcel-2.5.0/lib/node_modules/parcel/node_modules/@parcel/watcher
> node-gyp-build


> lmdb@2.2.4 install /nix/store/wv6z2ahhcn7gjr1k5a7jqjzxmn2dk14w-parcel-2.5.0/lib/node_modules/parcel/node_modules/lmdb
> node-gyp-build

...............] | : info lifecycle lmdb@2.2.4~install: lmdb@2.2.4[0m
> msgpackr-extract@1.1.4 install /nix/store/wv6z2ahhcn7gjr1k5a7jqjzxmn2dk14w-parcel-2.5.0/lib/node_modules/parcel/node_modules/msgpackr-extract
> node-gyp-build-optional-packages

sh: line 1: node-gyp-build-optional-packages: command not found
npm ERR! code ELIFECYCLE
npm ERR! syscall spawn
npm ERR! file sh
npm ERR! errno ENOENT
npm ERR! msgpackr-extract@1.1.4 install: `node-gyp-build-optional-packages`
npm ERR! spawn ENOENT
npm ERR!
npm ERR! Failed at the msgpackr-extract@1.1.4 install script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.

npm ERR! A complete log of this run can be found in:
npm ERR!     /private/tmp/nix-build-parcel-2.5.0.drv-0/.npm/_logs/2022-06-29T22_45_00_856Z-debug.log

error: builder for '/nix/store/9jzs2d3s6vgpnqgz5y7mm6f2wvximz5h-parcel-2.5.0.drv' failed with exit code 1;
       last 10 log lines:
       > npm ERR! errno ENOENT
       > npm ERR! msgpackr-extract@1.1.4 install: `node-gyp-build-optional-packages`
       > npm ERR! spawn ENOENT
       > npm ERR!
       > npm ERR! Failed at the msgpackr-extract@1.1.4 install script.
       > npm ERR! This is probably not a problem with npm. There is likely additional logging output above.
       >
       > npm ERR! A complete log of this run can be found in:
       > npm ERR!     /private/tmp/nix-build-parcel-2.5.0.drv-0/.npm/_logs/2022-06-29T22_45_00_856Z-debug.log
       >
       For full logs, run 'nix log /nix/store/9jzs2d3s6vgpnqgz5y7mm6f2wvximz5h-parcel-2.5.0.drv'.
```
### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.01 MiB download, 0.14 MiB unpacked):
  /nix/store/jzg7a9g8p40rg7zlbv3kk20wsyng35sq-nix-info
  /nix/store/vn167b5fvri4cvs947qshkzgy1rxsmin-DarwinTools-1
copying path '/nix/store/vn167b5fvri4cvs947qshkzgy1rxsmin-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/jzg7a9g8p40rg7zlbv3kk20wsyng35sq-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.5.0, macOS 12.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.9.1`
 - channels(vl): `"darwin"`
 - channels(root): `"nixpkgs-22.05-darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179640
