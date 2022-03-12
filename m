From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] funkwhale: init at 1.2.1
Date: Sat, 12 Mar 2022 22:56:24 +0000
Message-ID: <152160.c1065979911@nixpkgs.nixlore.dev>
In-Reply-To: <152160@nixpkgs.nixlore.dev>
References: <152160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152160#issuecomment-1065979911
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment, I'm getting something like:
```
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/raito/.cache/nixpkgs-review/pr-152160/build.nix
error: build of '/nix/store/mr61ri5d703pm9fxpjn0i4fv1v8qlm9a-python3.9-azure-core-1.21.1.drv' on 'ssh://dc1-playground-builder' failed: error: builder for '/nix/store/mr61ri5d703pm9fxpjn0i4fv1v8qlm9a-python3.9-azure-core-1.21.1.drv' failed with exit code 1;
              last 10 log lines:
              > ERROR tests/test_settings.py::TestStandardSettings::test_setting_exists[log_level]
              > ERROR tests/test_settings.py::TestStandardSettings::test_setting_exists[tracing_enabled]
              > ERROR tests/test_settings.py::TestStandardSettings::test_setting_env_var[log_level]
              > ERROR tests/test_settings.py::TestStandardSettings::test_setting_env_var[tracing_enabled]
              > ERROR tests/test_settings.py::TestStandardSettings::test_init - ValueError: D...
              > ERROR tests/test_settings.py::TestStandardSettings::test_config - ValueError:...
              > ERROR tests/test_settings.py::TestStandardSettings::test_defaults - ValueErro...
              > ERROR tests/test_settings.py::TestStandardSettings::test_current - ValueError...
              > ERROR tests/test_universal_pipeline.py::test_pipeline_context - ValueError: D...
              > ========= 53 passed, 838 deselected, 7 warnings, 178 errors in 46.78s ==========
              For full logs, run 'nix log /nix/store/mr61ri5d703pm9fxpjn0i4fv1v8qlm9a-python3.9-azure-core-1.21.1.drv'.
error: builder for '/nix/store/mr61ri5d703pm9fxpjn0i4fv1v8qlm9a-python3.9-azure-core-1.21.1.drv' failed with exit code 1;
       last 10 log lines:
       > ERROR tests/test_settings.py::TestStandardSettings::test_setting_exists[log_level]
       > ERROR tests/test_settings.py::TestStandardSettings::test_setting_exists[tracing_enabled]
       > ERROR tests/test_settings.py::TestStandardSettings::test_setting_env_var[log_level]
       > ERROR tests/test_settings.py::TestStandardSettings::test_setting_env_var[tracing_enabled]
       > ERROR tests/test_settings.py::TestStandardSettings::test_init - ValueError: D...
       > ERROR tests/test_settings.py::TestStandardSettings::test_config - ValueError:...
       > ERROR tests/test_settings.py::TestStandardSettings::test_defaults - ValueErro...
       > ERROR tests/test_settings.py::TestStandardSettings::test_current - ValueError...
       > ERROR tests/test_universal_pipeline.py::test_pipeline_context - ValueError: D...
       > ========= 53 passed, 838 deselected, 7 warnings, 178 errors in 46.78s ==========
       For full logs, run 'nix log /nix/store/mr61ri5d703pm9fxpjn0i4fv1v8qlm9a-python3.9-azure-core-1.21.1.drv'.
error: 1 dependencies of derivation '/nix/store/xpyp12r4wy8hfk6f2ivhq72y4xdyijfr-python3.9-azure-servicebus-7.5.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/635cvg56hzciyaqwr1yihscmxa12s5wp-python3.9-kombu-5.2.4.drv' failed to build
error: build of '/nix/store/6b19zxn95i5h2rys6q344knv54qfr6c9-tensorflow-2.7.1.drv' on 'ssh://dc1-playground-builder' failed: error: builder for '/nix/store/6b19zxn95i5h2rys6q344knv54qfr6c9-tensorflow-2.7.1.drv' failed with exit code 1;
              last 10 log lines:
              > [3,369 / 5,838] Compiling tensorflow/core/kernels/cwise_op_div.cc; 467s local ... (32 actions running)
              > [3,369 / 5,838] Compiling tensorflow/core/kernels/cwise_op_div.cc; 1167s local ... (32 actions running)
              > ERROR: /build/source/tensorflow/compiler/mlir/tensorflow/BUILD:436:15: C++ compilation of rule '//tensorflow/compiler/mlir/tensorflow:tensorflow_ops_n_z' failed (Exit 1): gcc failed: error executing command /nix/store/pja9g36cy32z3d51942jqk91a6l2d5nv-gcc-wrapper-10.3.0/bin/gcc -U_FORTIFY_SOURCE -fstack-protector -Wall -Wunused-but-set-parameter -Wno-free-nonheap-object -fno-omit-frame-pointer -g0 -O2 ... (remaining 136 argument(s) skipped)
              > gcc: fatal error: Killed signal terminated program cc1plus
              > compilation terminated.
              > INFO: Elapsed time: 2337.271s, Critical Path: 1211.43s
              > INFO: 3430 processes: 691 internal, 2739 local.
              > FAILED: Build did NOT complete successfully
              > FAILED: Build did NOT complete successfully
              > 
              For full logs, run 'nix log /nix/store/6b19zxn95i5h2rys6q344knv54qfr6c9-tensorflow-2.7.1.drv'.
error: 1 dependencies of derivation '/nix/store/4hnzmg4p0rrhx04pb3r1qkyg327xrijk-python3.9-celery-5.2.3.drv' failed to build
error: 2 dependencies of derivation '/nix/store/zbd00q5lwc6k6l8b65hd8ry37fcy5aa9-funkwhale-1.2.2.drv' failed to build
error: builder for '/nix/store/6b19zxn95i5h2rys6q344knv54qfr6c9-tensorflow-2.7.1.drv' failed with exit code 1;
       last 10 log lines:
       > [3,369 / 5,838] Compiling tensorflow/core/kernels/cwise_op_div.cc; 467s local ... (32 actions running)
       > [3,369 / 5,838] Compiling tensorflow/core/kernels/cwise_op_div.cc; 1167s local ... (32 actions running)
       > ERROR: /build/source/tensorflow/compiler/mlir/tensorflow/BUILD:436:15: C++ compilation of rule '//tensorflow/compiler/mlir/tensorflow:tensorflow_ops_n_z' failed (Exit 1): gcc failed: error executing command /nix/store/pja9g36cy32z3d51942jqk91a6l2d5nv-gcc-wrapper-10.3.0/bin/gcc -U_FORTIFY_SOURCE -fstack-protector -Wall -Wunused-but-set-parameter -Wno-free-nonheap-object -fno-omit-frame-pointer -g0 -O2 ... (remaining 136 argument(s) skipped)
       > gcc: fatal error: Killed signal terminated program cc1plus
       > compilation terminated.
       > INFO: Elapsed time: 2337.271s, Critical Path: 1211.43s
       > INFO: 3430 processes: 691 internal, 2739 local.
       > FAILED: Build did NOT complete successfully
       > FAILED: Build did NOT complete successfully
       >
       For full logs, run 'nix log /nix/store/6b19zxn95i5h2rys6q344knv54qfr6c9-tensorflow-2.7.1.drv'.
error: 1 dependencies of derivation '/nix/store/dqjgh358vp6cl9hb2f0rnxy8ykwqj9g9-python3.9-tensorflow-2.7.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rkvfw69vzk77wxx9pmn32b3aipwx3pr4-python3.9-tensorflow-datasets-4.4.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/bxd2ix73im2m9ghpnsrfjdqpayjqky2z-review-shell.drv' failed to build
``` while reviewing, did you encounter these errors @mweinelt ? Or is it just my machine who is not powerful enough for TensorFlow?
