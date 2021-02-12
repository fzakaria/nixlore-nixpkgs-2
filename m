From: "austinharris" <austinharris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libaom: disable runtime cpu detection on darwin
Date: Fri, 12 Feb 2021 07:11:42 +0000
Message-ID: <112685.c778021950@nixpkgs.nixlore.dev>
In-Reply-To: <112685@nixpkgs.nixlore.dev>
References: <112685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112685#issuecomment-778021950
X-GitHub-Login: austinharris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes compilation to fail for me on x86_64 darwin with several errors, for example:

`
[ 80%] Building ASM object /tmp/nix-build-libaom-2.0.0.drv-0/aom/build/asm_objects/aom_dsp_common_sse2/aom_convolve_copy_sse2.asm.o
/tmp/nix-build-libaom-2.0.0.drv-0/aom/build/config/aom_config.asm:50: error: undefined symbol OFF' (first use)
/tmp/nix-build-libaom-2.0.0.drv-0/aom/build/config/aom_config.asm:50: error:  (Each undefined symbol is reported only once.)
/tmp/nix-build-libaom-2.0.0.drv-0/aom/build/config/aom_config.asm:50: error: undefined symbol OFF' (first use)
/tmp/nix-build-libaom-2.0.0.drv-0/aom/build/config/aom_config.asm:50: error:  (Each undefined symbol is reported only once.)
make[2]: *** [CMakeFiles/aom.dir/build.make:181: asm_objects/aom_av1_encoder_ssse3/av1_quantize_ssse3_x86_64.asm.o] Error 1
`

@primeos, @bobrik can this please be reverted and a proper fix implemented that adds this configure option ONLY on aarch64-darwin? Unfortunately, I am not quite sure how to do that in nix.
