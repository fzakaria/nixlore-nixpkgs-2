From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-23.05 iteration 9 - 2023-10-10
Date: Tue, 17 Oct 2023 11:11:39 +0000
Message-ID: <260159.c1766196551@nixpkgs.nixlore.dev>
In-Reply-To: <260159@nixpkgs.nixlore.dev>
References: <260159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260159#issuecomment-1766196551
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken cross compilation of (some) things that depend on libcurl somehow, e.g.:
```
tpm2-tss> checking for strndup... yes
tpm2-tss> checking for reallocarray... yes
tpm2-tss> checking for libcrypto >= 1.1.0... yes
tpm2-tss> checking for EVP_sm3 in -lcrypto... yes
tpm2-tss> checking for json-c... yes
tpm2-tss> checking for libcurl... no
tpm2-tss> configure: error: Package requirements (libcurl) were not met:
tpm2-tss> 
tpm2-tss> Package 'libcurl' has no Name: field
tpm2-tss> 
tpm2-tss> Consider adjusting the PKG_CONFIG_PATH environment variable if you
tpm2-tss> installed software in a non-standard prefix.
tpm2-tss> 
tpm2-tss> Alternatively, you may set the environment variables CURL_CFLAGS
tpm2-tss> and CURL_LIBS to avoid the need to call pkg-config.
tpm2-tss> See the pkg-config man page for more details.
```
