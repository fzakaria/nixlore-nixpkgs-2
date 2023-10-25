From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yaml-cpp: 0.7.0 -> 0.8.0
Date: Wed, 25 Oct 2023 10:44:25 +0000
Message-ID: <249947.c1778991291@nixpkgs.nixlore.dev>
In-Reply-To: <249947@nixpkgs.nixlore.dev>
References: <249947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249947#issuecomment-1778991291
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mir: Failing on Hydra after recent staging merge.
```
[ RUN ] RealKMSOutputTest.drm_set_gamma
/build/source/tests/unit-tests/platforms/gbm-kms/kms/test_real_kms_output.cpp:503: Failure
Actual function call count doesn't match EXPECT_CALL(mock_drm, drmModeCrtcSetGamma(drm_fd, crtc_ids[0], gamma.red.size(), const_cast<uint16_t*>(gamma.red.data()), const_cast<uint16_t*>(gamma.green.data()), const_cast<uint16_t*>(gamma.blue.data())))...
Expected: to be called once
Actual: never called - unsatisfied and active
[ FAILED ] RealKMSOutputTest.drm_set_gamma (0 ms)
```
Looks to be https://github.com/MirServer/mir/issues/3019, so unrelated.

sysdig on hardened kernels: Failing since *checks date* 2022-04-17 according to Hydra, wow. *Very likely* unrelated.

I'll run a nixpkgs-review tonight to verify.
