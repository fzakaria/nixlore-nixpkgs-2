From: "patmuk" <patmuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Fri, 10 May 2024 14:14:00 +0000
Message-ID: <243448.c2104686264@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-2104686264
X-GitHub-Login: patmuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `flutter-unwrapped` is for building flutter itself. then `flutter-wrapped` is adding the artifacts and adding platform specific packages.

Ah, thanks for explaining!

> The issue is that when building for IOS it thinks the flutter root is the unwrapped derivation and not the wrapped derivation.(unlike any other build[web, linux, mac, android])

Yes! That is weird.
```
bash-5.2$ which flutter
/nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin/flutter

bash-5.2$ flutter build ios
(...)
Failed to build iOS app
Error (Xcode): Target release_unpack_ios failed: Error: Flutter failed to create a directory at
"/nix/store/j3fn6634lpxzlpd2ia6nnsfww9gd9ynb-flutter-3.19.4-unwrapped/bin/cache/artifacts".


Encountered error while building for device.
```
It is not an env, maybe some default somewhere?

printenv
```
bash-5.2$ printenv | grep unwrapped
bash-5.2$ 
bash-5.2$ printenv | grep wrapped
HOST_PATH=/nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin:/nix/store/smilc590vb4qp1dkck47505lfckqfjp7-just-1.25.2/bin:/nix/store/6alzhn01f4dfgk37piy2piqs3501ppw5-cocoapods-1.15.2/bin:/nix/store/mds9vp4m3ls8w1i6rf0531d939g3b0cv-xcodes-1.4.1/bin:/nix/store/15ad6jbld39fk667gflyaqavldr74jw4-zulu-ca-jdk-17.0.10/bin:/nix/store/4v2rdqvjda1ix4swic1wwgzsyfjvl112-android-sdk-env/bin:/nix/store/bmplzzdcxi0qcfvi28gpamk2rnjrnw0k-flutter_rust_bridge_codegen/bin:/nix/store/w57pn2nk28zv3xsbxb2gv0jg96jgz6dw-coreutils-9.5/bin:/nix/store/v6iqnxkn7gx3sn3zhm8wmq05xmnazc8s-findutils-4.9.0/bin:/nix/store/6gvrj4bry5w2l8h06vq3y9d8pph7q8hl-diffutils-3.10/bin:/nix/store/sllpbnvia68b48wp15bgv7xp7rahix3a-gnused-4.9/bin:/nix/store/5y4kjga9d6dabf75vpgpzvqi6xvahxkg-gnugrep-3.11/bin:/nix/store/c689i8fhbrdl59ms8376f164pns32dpa-gawk-5.2.2/bin:/nix/store/7q1rv1r7gyvm16321rmd3k1khn5qmqg5-gnutar-1.35/bin:/nix/store/8r88f2s47mj4jddim9bsvmqcm99bny6c-gzip-1.13/bin:/nix/store/14wpgvi3j3wmfw4iqny3s92crpbp1bw9-bzip2-1.0.8-bin/bin:/nix/store/j8hpk5601c511fxkrq7dwkr39d4msacq-gnumake-4.4.1/bin:/nix/store/93haq4cas597hmsmvq3g59rjf02c5frw-bash-5.2p26/bin:/nix/store/41ixc9bn58h90m8lbla8ij1gx53baxk4-patch-2.7.6/bin:/nix/store/dwazqyxzc2a7ra10nr50mvg0qnd409yr-xz-5.4.6-bin/bin:/nix/store/s2hs368znsbhizjkj8cwzfpyc0qyrd2p-file-5.45/bin
buildInputs=/nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links /nix/store/smilc590vb4qp1dkck47505lfckqfjp7-just-1.25.2 /nix/store/6alzhn01f4dfgk37piy2piqs3501ppw5-cocoapods-1.15.2 /nix/store/mds9vp4m3ls8w1i6rf0531d939g3b0cv-xcodes-1.4.1 /nix/store/15ad6jbld39fk667gflyaqavldr74jw4-zulu-ca-jdk-17.0.10 /nix/store/4v2rdqvjda1ix4swic1wwgzsyfjvl112-android-sdk-env /nix/store/bmplzzdcxi0qcfvi28gpamk2rnjrnw0k-flutter_rust_bridge_codegen
PATH=/nix/store/xfaxzqhrssasjzd3dza2zkli21x90g6z-flutter-wrapped-3.19.4-sdk-links/bin:/nix/store/smilc590vb4qp1dkck47505lfckqfjp7-just-1.25.2/bin:/nix/store/6alzhn01f4dfgk37piy2piqs3501ppw5-cocoapods-1.15.2/bin:/nix/store/mds9vp4m3ls8w1i6rf0531d939g3b0cv-xcodes-1.4.1/bin:/nix/store/15ad6jbld39fk667gflyaqavldr74jw4-zulu-ca-jdk-17.0.10/bin:/nix/store/4v2rdqvjda1ix4swic1wwgzsyfjvl112-android-sdk-env/bin:/nix/store/bmplzzdcxi0qcfvi28gpamk2rnjrnw0k-flutter_rust_bridge_codegen/bin:/nix/store/w57pn2nk28zv3xsbxb2gv0jg96jgz6dw-coreutils-9.5/bin:/nix/store/v6iqnxkn7gx3sn3zhm8wmq05xmnazc8s-findutils-4.9.0/bin:/nix/store/6gvrj4bry5w2l8h06vq3y9d8pph7q8hl-diffutils-3.10/bin:/nix/store/sllpbnvia68b48wp15bgv7xp7rahix3a-gnused-4.9/bin:/nix/store/5y4kjga9d6dabf75vpgpzvqi6xvahxkg-gnugrep-3.11/bin:/nix/store/c689i8fhbrdl59ms8376f164pns32dpa-gawk-5.2.2/bin:/nix/store/7q1rv1r7gyvm16321rmd3k1khn5qmqg5-gnutar-1.35/bin:/nix/store/8r88f2s47mj4jddim9bsvmqcm99bny6c-gzip-1.13/bin:/nix/store/14wpgvi3j3wmfw4iqny3s92crpbp1bw9-bzip2-1.0.8-bin/bin:/nix/store/j8hpk5601c511fxkrq7dwkr39d4msacq-gnumake-4.4.1/bin:/nix/store/93haq4cas597hmsmvq3g59rjf02c5frw-bash-5.2p26/bin:/nix/store/41ixc9bn58h90m8lbla8ij1gx53baxk4-patch-2.7.6/bin:/nix/store/dwazqyxzc2a7ra10nr50mvg0qnd409yr-xz-5.4.6-bin/bin:/nix/store/s2hs368znsbhizjkj8cwzfpyc0qyrd2p-file-5.45/bin:/etc/profiles/per-user/patmuk/bin:/Users/patmuk/.cargo/bin:/opt/homebrew/bin:/usr/local/bin:/Users/patmuk/.nix-profile/bin:/etc/profiles/per-user/patmuk/bin:/run/current-system/sw/bin:/nix/var/nix/profiles/default/bin:/usr/bin:/usr/sbin:/bin:/sbin
```
