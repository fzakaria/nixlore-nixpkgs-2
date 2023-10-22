From: "psanford" <psanford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add widevine support on aarch64
Date: Sun, 22 Oct 2023 00:30:50 +0000
Message-ID: <251085.c1773955665@nixpkgs.nixlore.dev>
In-Reply-To: <251085@nixpkgs.nixlore.dev>
References: <251085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251085#issuecomment-1773955665
X-GitHub-Login: psanford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't work for me on my aarch64 system (macbook m2 air). Chromium reports the following error when visiting a widevine site:

```
 [377601:1:1021/172733.020604:ERROR:cdm_module.cc(114)] CDM at /nix/store/qjbp2y9qbx88q518ny9ic49xhmcrv201-chromium-unwrapped-118.0.5993.88-wv/libexec/chromium/WidevineCdm/_platform_specific/linux_arm64/libwidevinecdm.so could not be loaded.
[377601:1:1021/172733.020667:ERROR:cdm_module.cc(115)] Error: /nix/store/qjbp2y9qbx88q518ny9ic49xhmcrv201-chromium-unwrapped-118.0.5993.88-wv/libexec/chromium/WidevineCdm/_platform_specific/linux_arm64/libwidevinecdm.so: cannot open shared object file: Operation not permitted
```


EDIT: I'm guessing the issue is 4k pages. I'll see if I can get this to work with the widevie_fixup.py script.
