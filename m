From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Mon, 27 Nov 2023 22:23:14 +0000
Message-ID: <257525.c1828722065@nixpkgs.nixlore.dev>
In-Reply-To: <257525@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#issuecomment-1828722065
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran the tests,

**installer.nix**:
```
/nix/store/fkwps4301063isl04d8zacyqqf4h1cy1-vm-test-run-installer-bcachefs-encrypted
/nix/store/v36qlf0yn0yf8nwsi16yaz5i3xvgrlfj-vm-test-run-installer-bcachefs-linux-testing
/nix/store/hj25siq9z6h926z0vgiw0b45yqhrw8ym-vm-test-run-installer-bcachefs-multi
/nix/store/6fw3rpf278cqlhv3pnjgpl3zfnyisin2-vm-test-run-installer-bcachefs-simple
/nix/store/fm9w7zpncjnn1sj3w06anhjsd0bnq7jx-vm-test-run-installer-bcachefs-upgrade-to-linux-testing
/nix/store/ynk8d63n3ahx0bzkpaznqxf3jwxqc5gm-vm-test-run-installer-btrfsSimple
/nix/store/3xqkhqxbc2ciipmzsbvlklxpdls82y3p-vm-test-run-installer-btrfsSubvolDefault
/nix/store/f01qj9h8bic3csr5fqm0z6phjzv8diik-vm-test-run-installer-btrfsSubvolEscape
/nix/store/v0ivy260cgm6f9ijy5jqba4cfzjy5wc5-vm-test-run-installer-btrfsSubvols
/nix/store/b85ml9gmbhy66qcs6jlyn84fvbagirwq-vm-test-run-installer-clevis-bcachefs
/nix/store/2402fr2iqanypdg25x5ni5w9rc85lvyv-vm-test-run-installer-clevis-bcachefs-fallback
/nix/store/6plb6k4lsx827n0c7yxmg6g4hgxpfiy0-vm-test-run-installer-clevis-luks
/nix/store/bpx7rn0bf4vvqsixc9s449fqjz0v3xjj-vm-test-run-installer-clevis-luks-fallback
/nix/store/7g2ck0whxx9s4z2ivkafdv7y000pppqg-vm-test-run-installer-clevis-zfs
/nix/store/i28lb7p6s4iapsh16qla1lzpxcj8scpc-vm-test-run-installer-clevis-zfs-fallback
/nix/store/mx90a24l7y0s7sk2w21nkia9y27v89bb-vm-test-run-installer-encryptedFSWithKeyfile
/nix/store/k25zdz02gp6rm2kbcmjdz0k3axphh46w-vm-test-run-installer-fullDiskEncryption
/nix/store/1j837jk9qrq2d3fkv0gks206lvvywwr2-vm-test-run-installer-luksroot-format1
/nix/store/7myhf0cpyl0pp6v35y6vgxinv766s3d0-vm-test-run-installer-luksroot-format1
/nix/store/drncc05mgpryg81wsc8y74cm46p23xmi-vm-test-run-installer-luksroot-format2
/nix/store/06rd14kc1p9gbi36ag1wyfagg365k2xw-vm-test-run-installer-lvm
/nix/store/n1vqpmwgwpj8vp4ja8prlz042xy6b6rq-vm-test-run-installer-separateBoot
/nix/store/zi6qahyic9kvb0650ck881ir3xp8hnmf-vm-test-run-installer-separateBootFat
/nix/store/yzsm2vd8rdh263yisl3j10hldskm5biz-vm-test-run-installer-simple
/nix/store/2c7sadj2hmbw6jx2230cv3b9rp6hsisy-vm-test-run-installer-simpleLabels
nix/store/b2mh48ixlmlxf66jx13gqkah2xl2v077-vm-test-run-installer-simpleProvided
nix/store/h98rqgc7w0i1s9fimqilmk9m7b8r1jpx-vm-test-run-installer-simpleUefiGrub
/nix/store/jzslmgw6hyci7sbn2vyh3zdvbbsjnga3-vm-test-run-installer-simpleUefiSystemdBoot
/nix/store/bp1rnj2icgaxaby5wm6jqffsrx6vkx64-vm-test-run-installer-switch-to-flake
/nix/store/5132cl5c25q5xcc0rgh3ym0pbv2v48hf-vm-test-run-installer-swraid
/nix/store/2vwfl4f6aq3cqq0291dr0ljjgyf7qlck-vm-test-run-installer-zfs-root
```

**installer-systemd-stage-1.nix**:
```
/nix/store/4ijpwi32x001f4xn1fb8ymsv0v7m3i87-vm-test-run-installer-btrfsSimple
/nix/store/vx3qppin8w3d0dnd64rsj7ydsdab3wdl-vm-test-run-installer-btrfsSubvolDefault
/nix/store/605h7rld4cc2dk9b6v6c5ij2n2anvpv9-vm-test-run-installer-btrfsSubvolEscape
/nix/store/zvyjjs30y9pv9w12zjnn1jwlj1x1fv6f-vm-test-run-installer-btrfsSubvols
/nix/store/vmg6khdiphvw0dygnmrrn9ybx1hmj71r-vm-test-run-installer-clevis-luks
/nix/store/mdh3yik0p4mzz0ilr91ipxnn6b7fzbif-vm-test-run-installer-clevis-luks-fallback
/nix/store/hdsfb64pmhv8ijfh07g824csxwh10igk-vm-test-run-installer-clevis-zfs
/nix/store/z8xqnwrzjnix9lgqkndqqm9j59bd8zzr-vm-test-run-installer-clevis-zfs-fallback
/nix/store/h3xxhafgfipnaahn8ik8iyic51zw8dr8-vm-test-run-installer-encryptedFSWithKeyfile
/nix/store/y0r4qv923x2p0p2ihsgkv6z11hp8nq4n-vm-test-run-installer-luksroot-format1
/nix/store/0jjjhp5q2qh3cyqr05l5yxh2islv58yk-vm-test-run-installer-luksroot-format1
/nix/store/fn2nyir1m6kzw50h0v22mzwzvmkfl0gl-vm-test-run-installer-luksroot-format2
/nix/store/q6hrczmb06i51nms1hifj6r9dahxsajk-vm-test-run-installer-separateBoot
/nix/store/c3nqd5mp1f4kcxnymx3rx68hhhwg66r7-vm-test-run-installer-separateBootFat
/nix/store/wkqikd3j5h04xpxxsnqzivih4nwvc778-vm-test-run-installer-simple
/nix/store/vczsi44z4yhg11by79sj1dm88hchr32q-vm-test-run-installer-simpleLabels
/nix/store/g9i9jr4sbx2zb7m0jadrz1gdifk7iplp-vm-test-run-installer-simpleProvided
/nix/store/pbrkr535b7zkx8vpwcwhlhznbbzcg6yf-vm-test-run-installer-simpleUefiGrub
/nix/store/n3xnlyihrhjy7dkw0yykz2barhhhjd15-vm-test-run-installer-simpleUefiSystemdBoot
/nix/store/6hkv31rd4g0yma4fr03n9pkvbg1kifyg-vm-test-run-installer-stratisRoot
/nix/store/w2f5ajg87n65cfc5bggn947irlgddl7w-vm-test-run-installer-swraid
/nix/store/dd2v8d9z2xg691d21wg3h903nhxrbm2c-vm-test-run-installer-zfs-root
```

I had to exclude tests that are already broken on Hydra. @RaitoBezarius you have access to the machine on which I performed the tests so if you want to check go ahead.
