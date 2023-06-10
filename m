From: "cbourjau" <cbourjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Sat, 10 Jun 2023 14:57:44 +0000
Message-ID: <226734.c1585696007@nixpkgs.nixlore.dev>
In-Reply-To: <226734@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#issuecomment-1585696007
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mmcv build still fails as remarked above. Most errors are related to `torch.distributed`. Do you have an idea what is going on, @benxiao ?

Log
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Sourcing setuptools-check-hook
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/6pmkrdgj9pg4v5g58j0yx164rpskvbsp-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/test_visualizer/test_visualizer.py
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Executing setuptoolsBuildPhase
running bdist_wheel
running build
running build_py
creating build
creating build/lib
creating build/lib/mmengine
copying mmengine/version.py -> build/lib/mmengine
copying mmengine/__init__.py -> build/lib/mmengine
creating build/lib/mmengine/visualization
copying mmengine/visualization/__init__.py -> build/lib/mmengine/visualization
copying mmengine/visualization/vis_backend.py -> build/lib/mmengine/visualization
copying mmengine/visualization/utils.py -> build/lib/mmengine/visualization
copying mmengine/visualization/visualizer.py -> build/lib/mmengine/visualization
creating build/lib/mmengine/evaluator
copying mmengine/evaluator/__init__.py -> build/lib/mmengine/evaluator
copying mmengine/evaluator/metric.py -> build/lib/mmengine/evaluator
copying mmengine/evaluator/utils.py -> build/lib/mmengine/evaluator
copying mmengine/evaluator/evaluator.py -> build/lib/mmengine/evaluator
creating build/lib/mmengine/analysis
copying mmengine/analysis/__init__.py -> build/lib/mmengine/analysis
copying mmengine/analysis/complexity_analysis.py -> build/lib/mmengine/analysis
copying mmengine/analysis/jit_analysis.py -> build/lib/mmengine/analysis
copying mmengine/analysis/print_helper.py -> build/lib/mmengine/analysis
copying mmengine/analysis/jit_handles.py -> build/lib/mmengine/analysis
creating build/lib/mmengine/structures
copying mmengine/structures/instance_data.py -> build/lib/mmengine/structures
copying mmengine/structures/pixel_data.py -> build/lib/mmengine/structures
copying mmengine/structures/__init__.py -> build/lib/mmengine/structures
copying mmengine/structures/base_data_element.py -> build/lib/mmengine/structures
copying mmengine/structures/label_data.py -> build/lib/mmengine/structures
creating build/lib/mmengine/fileio
copying mmengine/fileio/io.py -> build/lib/mmengine/fileio
copying mmengine/fileio/__init__.py -> build/lib/mmengine/fileio
copying mmengine/fileio/file_client.py -> build/lib/mmengine/fileio
copying mmengine/fileio/parse.py -> build/lib/mmengine/fileio
creating build/lib/mmengine/dist
copying mmengine/dist/__init__.py -> build/lib/mmengine/dist
copying mmengine/dist/utils.py -> build/lib/mmengine/dist
copying mmengine/dist/dist.py -> build/lib/mmengine/dist
creating build/lib/mmengine/config
copying mmengine/config/config.py -> build/lib/mmengine/config
copying mmengine/config/__init__.py -> build/lib/mmengine/config
copying mmengine/config/utils.py -> build/lib/mmengine/config
creating build/lib/mmengine/dataset
copying mmengine/dataset/base_dataset.py -> build/lib/mmengine/dataset
copying mmengine/dataset/__init__.py -> build/lib/mmengine/dataset
copying mmengine/dataset/utils.py -> build/lib/mmengine/dataset
copying mmengine/dataset/sampler.py -> build/lib/mmengine/dataset
copying mmengine/dataset/dataset_wrapper.py -> build/lib/mmengine/dataset
creating build/lib/mmengine/runner
copying mmengine/runner/runner.py -> build/lib/mmengine/runner
copying mmengine/runner/checkpoint.py -> build/lib/mmengine/runner
copying mmengine/runner/amp.py -> build/lib/mmengine/runner
copying mmengine/runner/__init__.py -> build/lib/mmengine/runner
copying mmengine/runner/priority.py -> build/lib/mmengine/runner
copying mmengine/runner/loops.py -> build/lib/mmengine/runner
copying mmengine/runner/utils.py -> build/lib/mmengine/runner
copying mmengine/runner/base_loop.py -> build/lib/mmengine/runner
copying mmengine/runner/log_processor.py -> build/lib/mmengine/runner
creating build/lib/mmengine/optim
copying mmengine/optim/__init__.py -> build/lib/mmengine/optim
creating build/lib/mmengine/utils
copying mmengine/utils/version_utils.py -> build/lib/mmengine/utils
copying mmengine/utils/misc.py -> build/lib/mmengine/utils
copying mmengine/utils/timer.py -> build/lib/mmengine/utils
copying mmengine/utils/__init__.py -> build/lib/mmengine/utils
copying mmengine/utils/progressbar.py -> build/lib/mmengine/utils
copying mmengine/utils/package_utils.py -> build/lib/mmengine/utils
copying mmengine/utils/path.py -> build/lib/mmengine/utils
copying mmengine/utils/manager.py -> build/lib/mmengine/utils
creating build/lib/mmengine/testing
copying mmengine/testing/__init__.py -> build/lib/mmengine/testing
copying mmengine/testing/runner_test_case.py -> build/lib/mmengine/testing
copying mmengine/testing/compare.py -> build/lib/mmengine/testing
creating build/lib/mmengine/hooks
copying mmengine/hooks/checkpoint_hook.py -> build/lib/mmengine/hooks
copying mmengine/hooks/hook.py -> build/lib/mmengine/hooks
copying mmengine/hooks/__init__.py -> build/lib/mmengine/hooks
copying mmengine/hooks/naive_visualization_hook.py -> build/lib/mmengine/hooks
copying mmengine/hooks/early_stopping_hook.py -> build/lib/mmengine/hooks
copying mmengine/hooks/param_scheduler_hook.py -> build/lib/mmengine/hooks
copying mmengine/hooks/test_time_aug_hook.py -> build/lib/mmengine/hooks
copying mmengine/hooks/profiler_hook.py -> build/lib/mmengine/hooks
copying mmengine/hooks/ema_hook.py -> build/lib/mmengine/hooks
copying mmengine/hooks/sampler_seed_hook.py -> build/lib/mmengine/hooks
copying mmengine/hooks/iter_timer_hook.py -> build/lib/mmengine/hooks
copying mmengine/hooks/logger_hook.py -> build/lib/mmengine/hooks
copying mmengine/hooks/runtime_info_hook.py -> build/lib/mmengine/hooks
copying mmengine/hooks/empty_cache_hook.py -> build/lib/mmengine/hooks
copying mmengine/hooks/sync_buffer_hook.py -> build/lib/mmengine/hooks
creating build/lib/mmengine/model
copying mmengine/model/averaged_model.py -> build/lib/mmengine/model
copying mmengine/model/test_time_aug.py -> build/lib/mmengine/model
copying mmengine/model/__init__.py -> build/lib/mmengine/model
copying mmengine/model/utils.py -> build/lib/mmengine/model
copying mmengine/model/base_module.py -> build/lib/mmengine/model
copying mmengine/model/weight_init.py -> build/lib/mmengine/model
creating build/lib/mmengine/registry
copying mmengine/registry/default_scope.py -> build/lib/mmengine/registry
copying mmengine/registry/build_functions.py -> build/lib/mmengine/registry
copying mmengine/registry/registry.py -> build/lib/mmengine/registry
copying mmengine/registry/__init__.py -> build/lib/mmengine/registry
copying mmengine/registry/utils.py -> build/lib/mmengine/registry
copying mmengine/registry/root.py -> build/lib/mmengine/registry
creating build/lib/mmengine/infer
copying mmengine/infer/__init__.py -> build/lib/mmengine/infer
copying mmengine/infer/infer.py -> build/lib/mmengine/infer
creating build/lib/mmengine/device
copying mmengine/device/__init__.py -> build/lib/mmengine/device
copying mmengine/device/utils.py -> build/lib/mmengine/device
creating build/lib/mmengine/hub
copying mmengine/hub/__init__.py -> build/lib/mmengine/hub
copying mmengine/hub/hub.py -> build/lib/mmengine/hub
creating build/lib/mmengine/logging
copying mmengine/logging/__init__.py -> build/lib/mmengine/logging
copying mmengine/logging/logger.py -> build/lib/mmengine/logging
copying mmengine/logging/history_buffer.py -> build/lib/mmengine/logging
copying mmengine/logging/message_hub.py -> build/lib/mmengine/logging
creating build/lib/mmengine/fileio/backends
copying mmengine/fileio/backends/local_backend.py -> build/lib/mmengine/fileio/backends
copying mmengine/fileio/backends/registry_utils.py -> build/lib/mmengine/fileio/backends
copying mmengine/fileio/backends/lmdb_backend.py -> build/lib/mmengine/fileio/backends
copying mmengine/fileio/backends/__init__.py -> build/lib/mmengine/fileio/backends
copying mmengine/fileio/backends/http_backend.py -> build/lib/mmengine/fileio/backends
copying mmengine/fileio/backends/petrel_backend.py -> build/lib/mmengine/fileio/backends
copying mmengine/fileio/backends/base.py -> build/lib/mmengine/fileio/backends
copying mmengine/fileio/backends/memcached_backend.py -> build/lib/mmengine/fileio/backends
creating build/lib/mmengine/fileio/handlers
copying mmengine/fileio/handlers/registry_utils.py -> build/lib/mmengine/fileio/handlers
copying mmengine/fileio/handlers/__init__.py -> build/lib/mmengine/fileio/handlers
copying mmengine/fileio/handlers/json_handler.py -> build/lib/mmengine/fileio/handlers
copying mmengine/fileio/handlers/pickle_handler.py -> build/lib/mmengine/fileio/handlers
copying mmengine/fileio/handlers/yaml_handler.py -> build/lib/mmengine/fileio/handlers
copying mmengine/fileio/handlers/base.py -> build/lib/mmengine/fileio/handlers
creating build/lib/mmengine/optim/optimizer
copying mmengine/optim/optimizer/optimizer_wrapper_dict.py -> build/lib/mmengine/optim/optimizer
copying mmengine/optim/optimizer/default_constructor.py -> build/lib/mmengine/optim/optimizer
copying mmengine/optim/optimizer/zero_optimizer.py -> build/lib/mmengine/optim/optimizer
copying mmengine/optim/optimizer/__init__.py -> build/lib/mmengine/optim/optimizer
copying mmengine/optim/optimizer/builder.py -> build/lib/mmengine/optim/optimizer
copying mmengine/optim/optimizer/optimizer_wrapper.py -> build/lib/mmengine/optim/optimizer
copying mmengine/optim/optimizer/amp_optimizer_wrapper.py -> build/lib/mmengine/optim/optimizer
copying mmengine/optim/optimizer/apex_optimizer_wrapper.py -> build/lib/mmengine/optim/optimizer
creating build/lib/mmengine/optim/scheduler
copying mmengine/optim/scheduler/lr_scheduler.py -> build/lib/mmengine/optim/scheduler
copying mmengine/optim/scheduler/param_scheduler.py -> build/lib/mmengine/optim/scheduler
copying mmengine/optim/scheduler/momentum_scheduler.py -> build/lib/mmengine/optim/scheduler
copying mmengine/optim/scheduler/__init__.py -> build/lib/mmengine/optim/scheduler
creating build/lib/mmengine/utils/dl_utils
copying mmengine/utils/dl_utils/misc.py -> build/lib/mmengine/utils/dl_utils
copying mmengine/utils/dl_utils/trace.py -> build/lib/mmengine/utils/dl_utils
copying mmengine/utils/dl_utils/setup_env.py -> build/lib/mmengine/utils/dl_utils
copying mmengine/utils/dl_utils/collect_env.py -> build/lib/mmengine/utils/dl_utils
copying mmengine/utils/dl_utils/parrots_wrapper.py -> build/lib/mmengine/utils/dl_utils
copying mmengine/utils/dl_utils/__init__.py -> build/lib/mmengine/utils/dl_utils
copying mmengine/utils/dl_utils/visualize.py -> build/lib/mmengine/utils/dl_utils
copying mmengine/utils/dl_utils/time_counter.py -> build/lib/mmengine/utils/dl_utils
copying mmengine/utils/dl_utils/hub.py -> build/lib/mmengine/utils/dl_utils
copying mmengine/utils/dl_utils/torch_ops.py -> build/lib/mmengine/utils/dl_utils
creating build/lib/mmengine/testing/_internal
copying mmengine/testing/_internal/__init__.py -> build/lib/mmengine/testing/_internal
copying mmengine/testing/_internal/distributed.py -> build/lib/mmengine/testing/_internal
creating build/lib/mmengine/model/wrappers
copying mmengine/model/wrappers/fully_sharded_distributed.py -> build/lib/mmengine/model/wrappers
copying mmengine/model/wrappers/seperate_distributed.py -> build/lib/mmengine/model/wrappers
copying mmengine/model/wrappers/__init__.py -> build/lib/mmengine/model/wrappers
copying mmengine/model/wrappers/distributed.py -> build/lib/mmengine/model/wrappers
copying mmengine/model/wrappers/utils.py -> build/lib/mmengine/model/wrappers
creating build/lib/mmengine/model/base_model
copying mmengine/model/base_model/__init__.py -> build/lib/mmengine/model/base_model
copying mmengine/model/base_model/base_model.py -> build/lib/mmengine/model/base_model
copying mmengine/model/base_model/data_preprocessor.py -> build/lib/mmengine/model/base_model
running egg_info
creating mmengine.egg-info
writing mmengine.egg-info/PKG-INFO
writing dependency_links to mmengine.egg-info/dependency_links.txt
writing requirements to mmengine.egg-info/requires.txt
writing top-level names to mmengine.egg-info/top_level.txt
writing manifest file 'mmengine.egg-info/SOURCES.txt'
reading manifest file 'mmengine.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
adding license file 'LICENSE'
writing manifest file 'mmengine.egg-info/SOURCES.txt'
copying mmengine/hub/deprecated.json -> build/lib/mmengine/hub
copying mmengine/hub/mmcls.json -> build/lib/mmengine/hub
copying mmengine/hub/openmmlab.json -> build/lib/mmengine/hub
copying mmengine/hub/torchvision_0.12.json -> build/lib/mmengine/hub
/nix/store/2dv925gw7r7x19q269wfpyjp67jbwyb4-python3.10-setuptools-67.4.0/lib/python3.10/site-packages/setuptools/command/install.py:34: SetuptoolsDeprecationWarning: setup.py install is deprecated. Use build and pip and other standards-based tools.
  warnings.warn(
installing to build/bdist.macosx-11.0-arm64/wheel
running install
running install_lib
creating build/bdist.macosx-11.0-arm64
creating build/bdist.macosx-11.0-arm64/wheel
creating build/bdist.macosx-11.0-arm64/wheel/mmengine
creating build/bdist.macosx-11.0-arm64/wheel/mmengine/visualization
copying build/lib/mmengine/visualization/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/visualization
copying build/lib/mmengine/visualization/vis_backend.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/visualization
copying build/lib/mmengine/visualization/utils.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/visualization
copying build/lib/mmengine/visualization/visualizer.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/visualization
creating build/bdist.macosx-11.0-arm64/wheel/mmengine/evaluator
copying build/lib/mmengine/evaluator/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/evaluator
copying build/lib/mmengine/evaluator/metric.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/evaluator
copying build/lib/mmengine/evaluator/utils.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/evaluator
copying build/lib/mmengine/evaluator/evaluator.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/evaluator
copying build/lib/mmengine/version.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine
creating build/bdist.macosx-11.0-arm64/wheel/mmengine/analysis
copying build/lib/mmengine/analysis/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/analysis
copying build/lib/mmengine/analysis/complexity_analysis.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/analysis
copying build/lib/mmengine/analysis/jit_analysis.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/analysis
copying build/lib/mmengine/analysis/print_helper.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/analysis
copying build/lib/mmengine/analysis/jit_handles.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/analysis
creating build/bdist.macosx-11.0-arm64/wheel/mmengine/structures
copying build/lib/mmengine/structures/instance_data.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/structures
copying build/lib/mmengine/structures/pixel_data.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/structures
copying build/lib/mmengine/structures/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/structures
copying build/lib/mmengine/structures/base_data_element.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/structures
copying build/lib/mmengine/structures/label_data.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/structures
creating build/bdist.macosx-11.0-arm64/wheel/mmengine/fileio
creating build/bdist.macosx-11.0-arm64/wheel/mmengine/fileio/backends
copying build/lib/mmengine/fileio/backends/local_backend.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/fileio/backends
copying build/lib/mmengine/fileio/backends/registry_utils.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/fileio/backends
copying build/lib/mmengine/fileio/backends/lmdb_backend.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/fileio/backends
copying build/lib/mmengine/fileio/backends/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/fileio/backends
copying build/lib/mmengine/fileio/backends/http_backend.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/fileio/backends
copying build/lib/mmengine/fileio/backends/petrel_backend.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/fileio/backends
copying build/lib/mmengine/fileio/backends/base.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/fileio/backends
copying build/lib/mmengine/fileio/backends/memcached_backend.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/fileio/backends
copying build/lib/mmengine/fileio/io.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/fileio
copying build/lib/mmengine/fileio/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/fileio
copying build/lib/mmengine/fileio/file_client.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/fileio
copying build/lib/mmengine/fileio/parse.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/fileio
creating build/bdist.macosx-11.0-arm64/wheel/mmengine/fileio/handlers
copying build/lib/mmengine/fileio/handlers/registry_utils.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/fileio/handlers
copying build/lib/mmengine/fileio/handlers/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/fileio/handlers
copying build/lib/mmengine/fileio/handlers/json_handler.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/fileio/handlers
copying build/lib/mmengine/fileio/handlers/pickle_handler.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/fileio/handlers
copying build/lib/mmengine/fileio/handlers/yaml_handler.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/fileio/handlers
copying build/lib/mmengine/fileio/handlers/base.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/fileio/handlers
creating build/bdist.macosx-11.0-arm64/wheel/mmengine/dist
copying build/lib/mmengine/dist/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/dist
copying build/lib/mmengine/dist/utils.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/dist
copying build/lib/mmengine/dist/dist.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/dist
creating build/bdist.macosx-11.0-arm64/wheel/mmengine/config
copying build/lib/mmengine/config/config.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/config
copying build/lib/mmengine/config/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/config
copying build/lib/mmengine/config/utils.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/config
creating build/bdist.macosx-11.0-arm64/wheel/mmengine/dataset
copying build/lib/mmengine/dataset/base_dataset.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/dataset
copying build/lib/mmengine/dataset/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/dataset
copying build/lib/mmengine/dataset/utils.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/dataset
copying build/lib/mmengine/dataset/sampler.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/dataset
copying build/lib/mmengine/dataset/dataset_wrapper.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/dataset
creating build/bdist.macosx-11.0-arm64/wheel/mmengine/runner
copying build/lib/mmengine/runner/runner.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/runner
copying build/lib/mmengine/runner/checkpoint.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/runner
copying build/lib/mmengine/runner/amp.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/runner
copying build/lib/mmengine/runner/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/runner
copying build/lib/mmengine/runner/priority.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/runner
copying build/lib/mmengine/runner/loops.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/runner
copying build/lib/mmengine/runner/utils.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/runner
copying build/lib/mmengine/runner/base_loop.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/runner
copying build/lib/mmengine/runner/log_processor.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/runner
creating build/bdist.macosx-11.0-arm64/wheel/mmengine/optim
creating build/bdist.macosx-11.0-arm64/wheel/mmengine/optim/optimizer
copying build/lib/mmengine/optim/optimizer/optimizer_wrapper_dict.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/optim/optimizer
copying build/lib/mmengine/optim/optimizer/default_constructor.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/optim/optimizer
copying build/lib/mmengine/optim/optimizer/zero_optimizer.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/optim/optimizer
copying build/lib/mmengine/optim/optimizer/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/optim/optimizer
copying build/lib/mmengine/optim/optimizer/builder.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/optim/optimizer
copying build/lib/mmengine/optim/optimizer/optimizer_wrapper.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/optim/optimizer
copying build/lib/mmengine/optim/optimizer/amp_optimizer_wrapper.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/optim/optimizer
copying build/lib/mmengine/optim/optimizer/apex_optimizer_wrapper.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/optim/optimizer
creating build/bdist.macosx-11.0-arm64/wheel/mmengine/optim/scheduler
copying build/lib/mmengine/optim/scheduler/lr_scheduler.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/optim/scheduler
copying build/lib/mmengine/optim/scheduler/param_scheduler.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/optim/scheduler
copying build/lib/mmengine/optim/scheduler/momentum_scheduler.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/optim/scheduler
copying build/lib/mmengine/optim/scheduler/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/optim/scheduler
copying build/lib/mmengine/optim/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/optim
copying build/lib/mmengine/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine
creating build/bdist.macosx-11.0-arm64/wheel/mmengine/utils
copying build/lib/mmengine/utils/version_utils.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/utils
copying build/lib/mmengine/utils/misc.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/utils
creating build/bdist.macosx-11.0-arm64/wheel/mmengine/utils/dl_utils
copying build/lib/mmengine/utils/dl_utils/misc.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/utils/dl_utils
copying build/lib/mmengine/utils/dl_utils/trace.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/utils/dl_utils
copying build/lib/mmengine/utils/dl_utils/setup_env.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/utils/dl_utils
copying build/lib/mmengine/utils/dl_utils/collect_env.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/utils/dl_utils
copying build/lib/mmengine/utils/dl_utils/parrots_wrapper.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/utils/dl_utils
copying build/lib/mmengine/utils/dl_utils/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/utils/dl_utils
copying build/lib/mmengine/utils/dl_utils/visualize.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/utils/dl_utils
copying build/lib/mmengine/utils/dl_utils/time_counter.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/utils/dl_utils
copying build/lib/mmengine/utils/dl_utils/hub.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/utils/dl_utils
copying build/lib/mmengine/utils/dl_utils/torch_ops.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/utils/dl_utils
copying build/lib/mmengine/utils/timer.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/utils
copying build/lib/mmengine/utils/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/utils
copying build/lib/mmengine/utils/progressbar.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/utils
copying build/lib/mmengine/utils/package_utils.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/utils
copying build/lib/mmengine/utils/path.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/utils
copying build/lib/mmengine/utils/manager.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/utils
creating build/bdist.macosx-11.0-arm64/wheel/mmengine/testing
creating build/bdist.macosx-11.0-arm64/wheel/mmengine/testing/_internal
copying build/lib/mmengine/testing/_internal/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/testing/_internal
copying build/lib/mmengine/testing/_internal/distributed.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/testing/_internal
copying build/lib/mmengine/testing/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/testing
copying build/lib/mmengine/testing/runner_test_case.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/testing
copying build/lib/mmengine/testing/compare.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/testing
creating build/bdist.macosx-11.0-arm64/wheel/mmengine/hooks
copying build/lib/mmengine/hooks/checkpoint_hook.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/hooks
copying build/lib/mmengine/hooks/hook.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/hooks
copying build/lib/mmengine/hooks/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/hooks
copying build/lib/mmengine/hooks/naive_visualization_hook.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/hooks
copying build/lib/mmengine/hooks/early_stopping_hook.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/hooks
copying build/lib/mmengine/hooks/param_scheduler_hook.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/hooks
copying build/lib/mmengine/hooks/test_time_aug_hook.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/hooks
copying build/lib/mmengine/hooks/profiler_hook.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/hooks
copying build/lib/mmengine/hooks/ema_hook.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/hooks
copying build/lib/mmengine/hooks/sampler_seed_hook.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/hooks
copying build/lib/mmengine/hooks/iter_timer_hook.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/hooks
copying build/lib/mmengine/hooks/logger_hook.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/hooks
copying build/lib/mmengine/hooks/runtime_info_hook.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/hooks
copying build/lib/mmengine/hooks/empty_cache_hook.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/hooks
copying build/lib/mmengine/hooks/sync_buffer_hook.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/hooks
creating build/bdist.macosx-11.0-arm64/wheel/mmengine/model
creating build/bdist.macosx-11.0-arm64/wheel/mmengine/model/wrappers
copying build/lib/mmengine/model/wrappers/fully_sharded_distributed.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/model/wrappers
copying build/lib/mmengine/model/wrappers/seperate_distributed.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/model/wrappers
copying build/lib/mmengine/model/wrappers/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/model/wrappers
copying build/lib/mmengine/model/wrappers/distributed.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/model/wrappers
copying build/lib/mmengine/model/wrappers/utils.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/model/wrappers
creating build/bdist.macosx-11.0-arm64/wheel/mmengine/model/base_model
copying build/lib/mmengine/model/base_model/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/model/base_model
copying build/lib/mmengine/model/base_model/base_model.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/model/base_model
copying build/lib/mmengine/model/base_model/data_preprocessor.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/model/base_model
copying build/lib/mmengine/model/averaged_model.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/model
copying build/lib/mmengine/model/test_time_aug.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/model
copying build/lib/mmengine/model/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/model
copying build/lib/mmengine/model/utils.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/model
copying build/lib/mmengine/model/base_module.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/model
copying build/lib/mmengine/model/weight_init.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/model
creating build/bdist.macosx-11.0-arm64/wheel/mmengine/registry
copying build/lib/mmengine/registry/default_scope.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/registry
copying build/lib/mmengine/registry/build_functions.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/registry
copying build/lib/mmengine/registry/registry.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/registry
copying build/lib/mmengine/registry/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/registry
copying build/lib/mmengine/registry/utils.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/registry
copying build/lib/mmengine/registry/root.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/registry
creating build/bdist.macosx-11.0-arm64/wheel/mmengine/infer
copying build/lib/mmengine/infer/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/infer
copying build/lib/mmengine/infer/infer.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/infer
creating build/bdist.macosx-11.0-arm64/wheel/mmengine/device
copying build/lib/mmengine/device/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/device
copying build/lib/mmengine/device/utils.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/device
creating build/bdist.macosx-11.0-arm64/wheel/mmengine/hub
copying build/lib/mmengine/hub/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/hub
copying build/lib/mmengine/hub/mmcls.json -> build/bdist.macosx-11.0-arm64/wheel/mmengine/hub
copying build/lib/mmengine/hub/hub.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/hub
copying build/lib/mmengine/hub/openmmlab.json -> build/bdist.macosx-11.0-arm64/wheel/mmengine/hub
copying build/lib/mmengine/hub/deprecated.json -> build/bdist.macosx-11.0-arm64/wheel/mmengine/hub
copying build/lib/mmengine/hub/torchvision_0.12.json -> build/bdist.macosx-11.0-arm64/wheel/mmengine/hub
creating build/bdist.macosx-11.0-arm64/wheel/mmengine/logging
copying build/lib/mmengine/logging/__init__.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/logging
copying build/lib/mmengine/logging/logger.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/logging
copying build/lib/mmengine/logging/history_buffer.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/logging
copying build/lib/mmengine/logging/message_hub.py -> build/bdist.macosx-11.0-arm64/wheel/mmengine/logging
running install_egg_info
Copying mmengine.egg-info to build/bdist.macosx-11.0-arm64/wheel/mmengine-0.7.3-py3.10.egg-info
running install_scripts
creating build/bdist.macosx-11.0-arm64/wheel/mmengine-0.7.3.dist-info/WHEEL
creating 'dist/mmengine-0.7.3-py3-none-any.whl' and adding 'build/bdist.macosx-11.0-arm64/wheel' to it
adding 'mmengine/__init__.py'
adding 'mmengine/version.py'
adding 'mmengine/analysis/__init__.py'
adding 'mmengine/analysis/complexity_analysis.py'
adding 'mmengine/analysis/jit_analysis.py'
adding 'mmengine/analysis/jit_handles.py'
adding 'mmengine/analysis/print_helper.py'
adding 'mmengine/config/__init__.py'
adding 'mmengine/config/config.py'
adding 'mmengine/config/utils.py'
adding 'mmengine/dataset/__init__.py'
adding 'mmengine/dataset/base_dataset.py'
adding 'mmengine/dataset/dataset_wrapper.py'
adding 'mmengine/dataset/sampler.py'
adding 'mmengine/dataset/utils.py'
adding 'mmengine/device/__init__.py'
adding 'mmengine/device/utils.py'
adding 'mmengine/dist/__init__.py'
adding 'mmengine/dist/dist.py'
adding 'mmengine/dist/utils.py'
adding 'mmengine/evaluator/__init__.py'
adding 'mmengine/evaluator/evaluator.py'
adding 'mmengine/evaluator/metric.py'
adding 'mmengine/evaluator/utils.py'
adding 'mmengine/fileio/__init__.py'
adding 'mmengine/fileio/file_client.py'
adding 'mmengine/fileio/io.py'
adding 'mmengine/fileio/parse.py'
adding 'mmengine/fileio/backends/__init__.py'
adding 'mmengine/fileio/backends/base.py'
adding 'mmengine/fileio/backends/http_backend.py'
adding 'mmengine/fileio/backends/lmdb_backend.py'
adding 'mmengine/fileio/backends/local_backend.py'
adding 'mmengine/fileio/backends/memcached_backend.py'
adding 'mmengine/fileio/backends/petrel_backend.py'
adding 'mmengine/fileio/backends/registry_utils.py'
adding 'mmengine/fileio/handlers/__init__.py'
adding 'mmengine/fileio/handlers/base.py'
adding 'mmengine/fileio/handlers/json_handler.py'
adding 'mmengine/fileio/handlers/pickle_handler.py'
adding 'mmengine/fileio/handlers/registry_utils.py'
adding 'mmengine/fileio/handlers/yaml_handler.py'
adding 'mmengine/hooks/__init__.py'
adding 'mmengine/hooks/checkpoint_hook.py'
adding 'mmengine/hooks/early_stopping_hook.py'
adding 'mmengine/hooks/ema_hook.py'
adding 'mmengine/hooks/empty_cache_hook.py'
adding 'mmengine/hooks/hook.py'
adding 'mmengine/hooks/iter_timer_hook.py'
adding 'mmengine/hooks/logger_hook.py'
adding 'mmengine/hooks/naive_visualization_hook.py'
adding 'mmengine/hooks/param_scheduler_hook.py'
adding 'mmengine/hooks/profiler_hook.py'
adding 'mmengine/hooks/runtime_info_hook.py'
adding 'mmengine/hooks/sampler_seed_hook.py'
adding 'mmengine/hooks/sync_buffer_hook.py'
adding 'mmengine/hooks/test_time_aug_hook.py'
adding 'mmengine/hub/__init__.py'
adding 'mmengine/hub/deprecated.json'
adding 'mmengine/hub/hub.py'
adding 'mmengine/hub/mmcls.json'
adding 'mmengine/hub/openmmlab.json'
adding 'mmengine/hub/torchvision_0.12.json'
adding 'mmengine/infer/__init__.py'
adding 'mmengine/infer/infer.py'
adding 'mmengine/logging/__init__.py'
adding 'mmengine/logging/history_buffer.py'
adding 'mmengine/logging/logger.py'
adding 'mmengine/logging/message_hub.py'
adding 'mmengine/model/__init__.py'
adding 'mmengine/model/averaged_model.py'
adding 'mmengine/model/base_module.py'
adding 'mmengine/model/test_time_aug.py'
adding 'mmengine/model/utils.py'
adding 'mmengine/model/weight_init.py'
adding 'mmengine/model/base_model/__init__.py'
adding 'mmengine/model/base_model/base_model.py'
adding 'mmengine/model/base_model/data_preprocessor.py'
adding 'mmengine/model/wrappers/__init__.py'
adding 'mmengine/model/wrappers/distributed.py'
adding 'mmengine/model/wrappers/fully_sharded_distributed.py'
adding 'mmengine/model/wrappers/seperate_distributed.py'
adding 'mmengine/model/wrappers/utils.py'
adding 'mmengine/optim/__init__.py'
adding 'mmengine/optim/optimizer/__init__.py'
adding 'mmengine/optim/optimizer/amp_optimizer_wrapper.py'
adding 'mmengine/optim/optimizer/apex_optimizer_wrapper.py'
adding 'mmengine/optim/optimizer/builder.py'
adding 'mmengine/optim/optimizer/default_constructor.py'
adding 'mmengine/optim/optimizer/optimizer_wrapper.py'
adding 'mmengine/optim/optimizer/optimizer_wrapper_dict.py'
adding 'mmengine/optim/optimizer/zero_optimizer.py'
adding 'mmengine/optim/scheduler/__init__.py'
adding 'mmengine/optim/scheduler/lr_scheduler.py'
adding 'mmengine/optim/scheduler/momentum_scheduler.py'
adding 'mmengine/optim/scheduler/param_scheduler.py'
adding 'mmengine/registry/__init__.py'
adding 'mmengine/registry/build_functions.py'
adding 'mmengine/registry/default_scope.py'
adding 'mmengine/registry/registry.py'
adding 'mmengine/registry/root.py'
adding 'mmengine/registry/utils.py'
adding 'mmengine/runner/__init__.py'
adding 'mmengine/runner/amp.py'
adding 'mmengine/runner/base_loop.py'
adding 'mmengine/runner/checkpoint.py'
adding 'mmengine/runner/log_processor.py'
adding 'mmengine/runner/loops.py'
adding 'mmengine/runner/priority.py'
adding 'mmengine/runner/runner.py'
adding 'mmengine/runner/utils.py'
adding 'mmengine/structures/__init__.py'
adding 'mmengine/structures/base_data_element.py'
adding 'mmengine/structures/instance_data.py'
adding 'mmengine/structures/label_data.py'
adding 'mmengine/structures/pixel_data.py'
adding 'mmengine/testing/__init__.py'
adding 'mmengine/testing/compare.py'
adding 'mmengine/testing/runner_test_case.py'
adding 'mmengine/testing/_internal/__init__.py'
adding 'mmengine/testing/_internal/distributed.py'
adding 'mmengine/utils/__init__.py'
adding 'mmengine/utils/manager.py'
adding 'mmengine/utils/misc.py'
adding 'mmengine/utils/package_utils.py'
adding 'mmengine/utils/path.py'
adding 'mmengine/utils/progressbar.py'
adding 'mmengine/utils/timer.py'
adding 'mmengine/utils/version_utils.py'
adding 'mmengine/utils/dl_utils/__init__.py'
adding 'mmengine/utils/dl_utils/collect_env.py'
adding 'mmengine/utils/dl_utils/hub.py'
adding 'mmengine/utils/dl_utils/misc.py'
adding 'mmengine/utils/dl_utils/parrots_wrapper.py'
adding 'mmengine/utils/dl_utils/setup_env.py'
adding 'mmengine/utils/dl_utils/time_counter.py'
adding 'mmengine/utils/dl_utils/torch_ops.py'
adding 'mmengine/utils/dl_utils/trace.py'
adding 'mmengine/utils/dl_utils/visualize.py'
adding 'mmengine/visualization/__init__.py'
adding 'mmengine/visualization/utils.py'
adding 'mmengine/visualization/vis_backend.py'
adding 'mmengine/visualization/visualizer.py'
adding 'mmengine-0.7.3.dist-info/LICENSE'
adding 'mmengine-0.7.3.dist-info/METADATA'
adding 'mmengine-0.7.3.dist-info/WHEEL'
adding 'mmengine-0.7.3.dist-info/top_level.txt'
adding 'mmengine-0.7.3.dist-info/RECORD'
removing build/bdist.macosx-11.0-arm64/wheel
Finished executing setuptoolsBuildPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing pipInstallPhase
/private/tmp/nix-build-python3.10-mmengine-0.7.3.drv-0/source/dist /private/tmp/nix-build-python3.10-mmengine-0.7.3.drv-0/source
Processing ./mmengine-0.7.3-py3-none-any.whl
Requirement already satisfied: yapf in /nix/store/ikdxjsjry16ibn6arr2s428j70syhyr8-python3.10-yapf-0.32.0/lib/python3.10/site-packages (from mmengine==0.7.3) (0.32.0)
Requirement already satisfied: termcolor in /nix/store/w6wh78gplgs4ggvpw02fzlxp4p3kjfgl-python3.10-termcolor-2.2.0/lib/python3.10/site-packages (from mmengine==0.7.3) (2.2.0)
Requirement already satisfied: rich in /nix/store/xjl3dpmhgg6c1ddbm6wdlp2aa9vlfpgr-python3.10-rich-13.3.5/lib/python3.10/site-packages (from mmengine==0.7.3) (13.3.5)
Requirement already satisfied: matplotlib in /nix/store/87q27yw366yic9bqp6qwjgh0sw717p3f-python3.10-matplotlib-3.7.1/lib/python3.10/site-packages (from mmengine==0.7.3) (3.7.1)
Requirement already satisfied: addict in /nix/store/2f6y5yfamxnl0skghwm7hyd6a74k7bnj-python3.10-addict-2.4.0/lib/python3.10/site-packages (from mmengine==0.7.3) (2.4.0)
Requirement already satisfied: pyyaml in /nix/store/6jmm7wfdgxxkcihlsjxxiklhcrz1ka4z-python3.10-pyyaml-6.0/lib/python3.10/site-packages (from mmengine==0.7.3) (6.0)
Requirement already satisfied: numpy in /nix/store/3ch6q76ignm6l75l6wx1wv4mbhn5cy2h-python3.10-numpy-1.24.2/lib/python3.10/site-packages (from mmengine==0.7.3) (1.24.2)
Requirement already satisfied: kiwisolver>=1.0.1 in /nix/store/nq9qdwqym5qw83i0yqaxk4414zxcd8j2-python3.10-kiwisolver-1.4.4/lib/python3.10/site-packages (from matplotlib->mmengine==0.7.3) (1.4.4)
Requirement already satisfied: pillow>=6.2.0 in /nix/store/ngyfla81ns5s57fqcnfj4la2j95dx1hd-python3.10-pillow-9.4.0/lib/python3.10/site-packages (from matplotlib->mmengine==0.7.3) (9.4.0)
Requirement already satisfied: pyparsing>=2.3.1 in /nix/store/rjz7nvaxkypm0hk89f686v06iyg4p96d-python3.10-pyparsing-3.0.9/lib/python3.10/site-packages (from matplotlib->mmengine==0.7.3) (3.0.9)
Requirement already satisfied: cycler>=0.10 in /nix/store/3rcpk0sd21mqhmjgp61x7nr6riqqgbf3-python3.10-cycler-0.11.0/lib/python3.10/site-packages (from matplotlib->mmengine==0.7.3) (0.11.0)
Requirement already satisfied: python-dateutil>=2.7 in /nix/store/9ykw9fxxcd0z2gxldbx4awi9xzqhjj10-python3.10-python-dateutil-2.8.2/lib/python3.10/site-packages (from matplotlib->mmengine==0.7.3) (2.8.2)
Requirement already satisfied: contourpy>=1.0.1 in /nix/store/5hx778b56hb21l22hybaw7hg3c4x6yl8-python3.10-contourpy-1.0.7/lib/python3.10/site-packages (from matplotlib->mmengine==0.7.3) (1.0.7)
Requirement already satisfied: fonttools>=4.22.0 in /nix/store/3x169780n9rwz87mxabx6a2iwdpz9bdp-python3.10-fonttools-4.38.0/lib/python3.10/site-packages (from matplotlib->mmengine==0.7.3) (4.38.0)
Requirement already satisfied: packaging>=20.0 in /nix/store/6ni4ldcws31zl8f0n4jfqn32mic1fz7x-python3.10-packaging-23.0/lib/python3.10/site-packages (from matplotlib->mmengine==0.7.3) (23.0)
Requirement already satisfied: pygments<3.0.0,>=2.13.0 in /nix/store/l8v3adk55cp2qkgh5c7z9m5liw9wkb0s-python3.10-pygments-2.14.0/lib/python3.10/site-packages (from rich->mmengine==0.7.3) (2.14.0)
Requirement already satisfied: markdown-it-py<3.0.0,>=2.2.0 in /nix/store/a83r1a4hwlcf4i4ppisbzkscb7npjffw-python3.10-markdown-it-py-2.2.0/lib/python3.10/site-packages (from rich->mmengine==0.7.3) (2.2.0)
Requirement already satisfied: mdurl~=0.1 in /nix/store/ywihv9nbnnw1qrj1665qbjw9x29zyz9n-python3.10-mdurl-0.1.2/lib/python3.10/site-packages (from markdown-it-py<3.0.0,>=2.2.0->rich->mmengine==0.7.3) (0.1.2)
Requirement already satisfied: six>=1.5 in /nix/store/saav4lmpiwzbqlhcby5ddskfdy1i3d66-python3.10-six-1.16.0/lib/python3.10/site-packages (from python-dateutil>=2.7->matplotlib->mmengine==0.7.3) (1.16.0)
Installing collected packages: mmengine
Successfully installed mmengine-0.7.3
/private/tmp/nix-build-python3.10-mmengine-0.7.3.drv-0/source
Finished executing pipInstallPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
checking for references to /private/tmp/nix-build-python3.10-mmengine-0.7.3.drv-0/ in /nix/store/2m3mvvdwihd30rkdqq5rd0plvqnjw2nw-python3.10-mmengine-0.7.3...
patching script interpreter paths in /nix/store/2m3mvvdwihd30rkdqq5rd0plvqnjw2nw-python3.10-mmengine-0.7.3
stripping (with command strip and flags -S) in  /nix/store/2m3mvvdwihd30rkdqq5rd0plvqnjw2nw-python3.10-mmengine-0.7.3/lib
checking for references to /private/tmp/nix-build-python3.10-mmengine-0.7.3.drv-0/ in /nix/store/0vz84n389hr4h19c4q36zb5x3h5hab7w-python3.10-mmengine-0.7.3-dist...
patching script interpreter paths in /nix/store/0vz84n389hr4h19c4q36zb5x3h5hab7w-python3.10-mmengine-0.7.3-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
@nix { "action": "setPhase", "phase": "installCheckPhase" }
running install tests
no Makefile or custom installCheckPhase, doing nothing
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: mmengine
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
pytestCheckPhase
Executing pytestCheckPhase
[1m============================= test session starts ==============================[0m
platform darwin -- Python 3.10.11, pytest-7.2.1, pluggy-1.0.0
rootdir: /private/tmp/nix-build-python3.10-mmengine-0.7.3.drv-0/source, configfile: pytest.ini, testpaths: tests
plugins: requests-mock-1.10.0
[1mcollecting ... [0m[1m
collecting 4 items                                                             [0m[1m
collecting 70 items / 3 errors                                                 [0m[1m
collecting 185 items / 19 errors                                               [0m[1m
collecting 217 items / 35 errors                                               [0m[1m
collecting 243 items / 42 errors                                               [0m[1m
collected 306 items / 46 errors / 28 deselected / 278 selected                 [0m

==================================== ERRORS ====================================
[31m[1m__________ ERROR collecting tests/test_analysis/test_print_helper.py ___________[0m
[1m[31mtests/test_analysis/test_print_helper.py[0m:10: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mutils[39;49;00m[04m[96m.[39;49;00m[04m[96mdl_utils[39;49;00m [94mimport[39;49;00m TORCH_VERSION[90m[39;49;00m
[1m[31mmmengine/utils/dl_utils/__init__.py[0m:8: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mtime_counter[39;49;00m [94mimport[39;49;00m TimeCounter[90m[39;49;00m
[1m[31mmmengine/utils/dl_utils/time_counter.py[0m:7: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m[04m[96m.[39;49;00m[04m[96mutils[39;49;00m [94mimport[39;49;00m master_only[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m_____________ ERROR collecting tests/test_data/test_data_utils.py ______________[0m
[1m[31mtests/test_data/test_data_utils.py[0m:7: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdataset[39;49;00m [94mimport[39;49;00m default_collate, pseudo_collate[90m[39;49;00m
[1m[31mmmengine/dataset/__init__.py[0m:4: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96msampler[39;49;00m [94mimport[39;49;00m DefaultSampler, InfiniteSampler[90m[39;49;00m
[1m[31mmmengine/dataset/sampler.py[0m:9: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m get_dist_info, sync_random_seed[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m___________ ERROR collecting tests/test_dataset/test_base_dataset.py ___________[0m
[1m[31mtests/test_dataset/test_base_dataset.py[0m:9: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdataset[39;49;00m [94mimport[39;49;00m (BaseDataset, ClassBalancedDataset, Compose,[90m[39;49;00m
[1m[31mmmengine/dataset/__init__.py[0m:4: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96msampler[39;49;00m [94mimport[39;49;00m DefaultSampler, InfiniteSampler[90m[39;49;00m
[1m[31mmmengine/dataset/sampler.py[0m:9: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m get_dist_info, sync_random_seed[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m_____________ ERROR collecting tests/test_dataset/test_sampler.py ______________[0m
[1m[31mtests/test_dataset/test_sampler.py[0m:9: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdataset[39;49;00m [94mimport[39;49;00m DefaultSampler, InfiniteSampler[90m[39;49;00m
[1m[31mmmengine/dataset/__init__.py[0m:4: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96msampler[39;49;00m [94mimport[39;49;00m DefaultSampler, InfiniteSampler[90m[39;49;00m
[1m[31mmmengine/dataset/sampler.py[0m:9: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m get_dist_info, sync_random_seed[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m________________ ERROR collecting tests/test_dist/test_dist.py _________________[0m
[1m[31mtests/test_dist/test_dist.py[0m:13: in <module>
    [94mimport[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mas[39;49;00m [04m[96mdist[39;49;00m[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m________________ ERROR collecting tests/test_dist/test_utils.py ________________[0m
[1m[31mtests/test_dist/test_utils.py[0m:10: in <module>
    [94mimport[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mas[39;49;00m [04m[96mdist[39;49;00m[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m___________ ERROR collecting tests/test_evaluator/test_evaluator.py ____________[0m
[1m[31mtests/test_evaluator/test_evaluator.py[0m:10: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mevaluator[39;49;00m [94mimport[39;49;00m BaseMetric, Evaluator, get_metric_value[90m[39;49;00m
[1m[31mmmengine/evaluator/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mevaluator[39;49;00m [94mimport[39;49;00m Evaluator[90m[39;49;00m
[1m[31mmmengine/evaluator/evaluator.py[0m:4: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdataset[39;49;00m [94mimport[39;49;00m pseudo_collate[90m[39;49;00m
[1m[31mmmengine/dataset/__init__.py[0m:4: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96msampler[39;49;00m [94mimport[39;49;00m DefaultSampler, InfiniteSampler[90m[39;49;00m
[1m[31mmmengine/dataset/sampler.py[0m:9: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m get_dist_info, sync_random_seed[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m_____________ ERROR collecting tests/test_evaluator/test_metric.py _____________[0m
[1m[31mtests/test_evaluator/test_metric.py[0m:9: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mevaluator[39;49;00m [94mimport[39;49;00m DumpResults[90m[39;49;00m
[1m[31mmmengine/evaluator/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mevaluator[39;49;00m [94mimport[39;49;00m Evaluator[90m[39;49;00m
[1m[31mmmengine/evaluator/evaluator.py[0m:4: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdataset[39;49;00m [94mimport[39;49;00m pseudo_collate[90m[39;49;00m
[1m[31mmmengine/dataset/__init__.py[0m:4: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96msampler[39;49;00m [94mimport[39;49;00m DefaultSampler, InfiniteSampler[90m[39;49;00m
[1m[31mmmengine/dataset/sampler.py[0m:9: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m get_dist_info, sync_random_seed[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m__________ ERROR collecting tests/test_hooks/test_checkpoint_hook.py ___________[0m
[1m[31mtests/test_hooks/test_checkpoint_hook.py[0m:12: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mevaluator[39;49;00m [94mimport[39;49;00m BaseMetric[90m[39;49;00m
[1m[31mmmengine/evaluator/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mevaluator[39;49;00m [94mimport[39;49;00m Evaluator[90m[39;49;00m
[1m[31mmmengine/evaluator/evaluator.py[0m:4: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdataset[39;49;00m [94mimport[39;49;00m pseudo_collate[90m[39;49;00m
[1m[31mmmengine/dataset/__init__.py[0m:4: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96msampler[39;49;00m [94mimport[39;49;00m DefaultSampler, InfiniteSampler[90m[39;49;00m
[1m[31mmmengine/dataset/sampler.py[0m:9: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m get_dist_info, sync_random_seed[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m________ ERROR collecting tests/test_hooks/test_early_stopping_hook.py _________[0m
[1m[31mtests/test_hooks/test_early_stopping_hook.py[0m:12: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mevaluator[39;49;00m [94mimport[39;49;00m BaseMetric[90m[39;49;00m
[1m[31mmmengine/evaluator/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mevaluator[39;49;00m [94mimport[39;49;00m Evaluator[90m[39;49;00m
[1m[31mmmengine/evaluator/evaluator.py[0m:4: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdataset[39;49;00m [94mimport[39;49;00m pseudo_collate[90m[39;49;00m
[1m[31mmmengine/dataset/__init__.py[0m:4: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96msampler[39;49;00m [94mimport[39;49;00m DefaultSampler, InfiniteSampler[90m[39;49;00m
[1m[31mmmengine/dataset/sampler.py[0m:9: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m get_dist_info, sync_random_seed[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m______________ ERROR collecting tests/test_hooks/test_ema_hook.py ______________[0m
[1m[31mtests/test_hooks/test_ema_hook.py[0m:9: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mhooks[39;49;00m [94mimport[39;49;00m EMAHook[90m[39;49;00m
[1m[31mmmengine/hooks/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mcheckpoint_hook[39;49;00m [94mimport[39;49;00m CheckpointHook[90m[39;49;00m
[1m[31mmmengine/hooks/checkpoint_hook.py[0m:10: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m is_main_process, master_only[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m__________ ERROR collecting tests/test_hooks/test_empty_cache_hook.py __________[0m
[31mImportError while importing test module '/private/tmp/nix-build-python3.10-mmengine-0.7.3.drv-0/source/tests/test_hooks/test_empty_cache_hook.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/x1nk3q6shnsfqphmq2l27gf585wnpf1x-python3-3.10.11/lib/python3.10/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_hooks/test_empty_cache_hook.py:4: in <module>
    from mmengine.testing import RunnerTestCase
mmengine/testing/__init__.py:6: in <module>
    from .runner_test_case import RunnerTestCase
mmengine/testing/runner_test_case.py:13: in <module>
    from torch.distributed import destroy_process_group
E   ImportError: cannot import name 'destroy_process_group' from 'torch.distributed' (/nix/store/7xb76wmvv64wdaa57v9xldhgygi2h47c-python3.10-torch-2.0.1/lib/python3.10/site-packages/torch/distributed/__init__.py)[0m
[31m[1m________________ ERROR collecting tests/test_hooks/test_hook.py ________________[0m
[1m[31mtests/test_hooks/test_hook.py[0m:4: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mhooks[39;49;00m [94mimport[39;49;00m Hook[90m[39;49;00m
[1m[31mmmengine/hooks/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mcheckpoint_hook[39;49;00m [94mimport[39;49;00m CheckpointHook[90m[39;49;00m
[1m[31mmmengine/hooks/checkpoint_hook.py[0m:10: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m is_main_process, master_only[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m__________ ERROR collecting tests/test_hooks/test_iter_timer_hook.py ___________[0m
[1m[31mtests/test_hooks/test_iter_timer_hook.py[0m:5: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mhooks[39;49;00m [94mimport[39;49;00m IterTimerHook[90m[39;49;00m
[1m[31mmmengine/hooks/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mcheckpoint_hook[39;49;00m [94mimport[39;49;00m CheckpointHook[90m[39;49;00m
[1m[31mmmengine/hooks/checkpoint_hook.py[0m:10: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m is_main_process, master_only[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m____________ ERROR collecting tests/test_hooks/test_logger_hook.py _____________[0m
[1m[31mtests/test_hooks/test_logger_hook.py[0m:11: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mhooks[39;49;00m [94mimport[39;49;00m LoggerHook[90m[39;49;00m
[1m[31mmmengine/hooks/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mcheckpoint_hook[39;49;00m [94mimport[39;49;00m CheckpointHook[90m[39;49;00m
[1m[31mmmengine/hooks/checkpoint_hook.py[0m:10: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m is_main_process, master_only[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m______ ERROR collecting tests/test_hooks/test_naive_visualization_hook.py ______[0m
[1m[31mtests/test_hooks/test_naive_visualization_hook.py[0m:6: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mhooks[39;49;00m [94mimport[39;49;00m NaiveVisualizationHook[90m[39;49;00m
[1m[31mmmengine/hooks/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mcheckpoint_hook[39;49;00m [94mimport[39;49;00m CheckpointHook[90m[39;49;00m
[1m[31mmmengine/hooks/checkpoint_hook.py[0m:10: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m is_main_process, master_only[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m________ ERROR collecting tests/test_hooks/test_param_scheduler_hook.py ________[0m
[1m[31mtests/test_hooks/test_param_scheduler_hook.py[0m:5: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mhooks[39;49;00m [94mimport[39;49;00m ParamSchedulerHook[90m[39;49;00m
[1m[31mmmengine/hooks/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mcheckpoint_hook[39;49;00m [94mimport[39;49;00m CheckpointHook[90m[39;49;00m
[1m[31mmmengine/hooks/checkpoint_hook.py[0m:10: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m is_main_process, master_only[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m__________ ERROR collecting tests/test_hooks/test_prepare_tta_hook.py __________[0m
[1m[31mtests/test_hooks/test_prepare_tta_hook.py[0m:7: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mhooks[39;49;00m [94mimport[39;49;00m Hook, PrepareTTAHook[90m[39;49;00m
[1m[31mmmengine/hooks/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mcheckpoint_hook[39;49;00m [94mimport[39;49;00m CheckpointHook[90m[39;49;00m
[1m[31mmmengine/hooks/checkpoint_hook.py[0m:10: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m is_main_process, master_only[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m___________ ERROR collecting tests/test_hooks/test_profiler_hook.py ____________[0m
[1m[31mtests/test_hooks/test_profiler_hook.py[0m:10: in <module>
    [94mimport[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mhooks[39;49;00m[90m[39;49;00m
[1m[31mmmengine/hooks/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mcheckpoint_hook[39;49;00m [94mimport[39;49;00m CheckpointHook[90m[39;49;00m
[1m[31mmmengine/hooks/checkpoint_hook.py[0m:10: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m is_main_process, master_only[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m_________ ERROR collecting tests/test_hooks/test_runtime_info_hook.py __________[0m
[1m[31mtests/test_hooks/test_runtime_info_hook.py[0m:8: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mhooks[39;49;00m [94mimport[39;49;00m RuntimeInfoHook[90m[39;49;00m
[1m[31mmmengine/hooks/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mcheckpoint_hook[39;49;00m [94mimport[39;49;00m CheckpointHook[90m[39;49;00m
[1m[31mmmengine/hooks/checkpoint_hook.py[0m:10: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m is_main_process, master_only[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m_________ ERROR collecting tests/test_hooks/test_sampler_seed_hook.py __________[0m
[1m[31mtests/test_hooks/test_sampler_seed_hook.py[0m:4: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mhooks[39;49;00m [94mimport[39;49;00m DistSamplerSeedHook[90m[39;49;00m
[1m[31mmmengine/hooks/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mcheckpoint_hook[39;49;00m [94mimport[39;49;00m CheckpointHook[90m[39;49;00m
[1m[31mmmengine/hooks/checkpoint_hook.py[0m:10: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m is_main_process, master_only[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m_________ ERROR collecting tests/test_hooks/test_sync_buffers_hook.py __________[0m
[1m[31mtests/test_hooks/test_sync_buffers_hook.py[0m:4: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mhooks[39;49;00m [94mimport[39;49;00m SyncBuffersHook[90m[39;49;00m
[1m[31mmmengine/hooks/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mcheckpoint_hook[39;49;00m [94mimport[39;49;00m CheckpointHook[90m[39;49;00m
[1m[31mmmengine/hooks/checkpoint_hook.py[0m:10: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m is_main_process, master_only[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m_________________ ERROR collecting tests/test_hub/test_hub.py __________________[0m
[1m[31mtests/test_hub/test_hub.py[0m:7: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mhub[39;49;00m [94mimport[39;49;00m get_config, get_model[90m[39;49;00m
[1m[31mmmengine/hub/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mhub[39;49;00m [94mimport[39;49;00m get_config, get_model[90m[39;49;00m
[1m[31mmmengine/hub/hub.py[0m:10: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mrunner[39;49;00m [94mimport[39;49;00m load_checkpoint[90m[39;49;00m
[1m[31mmmengine/runner/__init__.py[0m:4: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mcheckpoint[39;49;00m [94mimport[39;49;00m (CheckpointLoader, find_latest_checkpoint,[90m[39;49;00m
[1m[31mmmengine/runner/checkpoint.py[0m:16: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m get_dist_info[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m_______________ ERROR collecting tests/test_infer/test_infer.py ________________[0m
[1m[31mtests/test_infer/test_infer.py[0m:10: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96minfer[39;49;00m [94mimport[39;49;00m BaseInferencer[90m[39;49;00m
[1m[31mmmengine/infer/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96minfer[39;49;00m [94mimport[39;49;00m BaseInferencer[90m[39;49;00m
[1m[31mmmengine/infer/infer.py[0m:19: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdataset[39;49;00m [94mimport[39;49;00m pseudo_collate[90m[39;49;00m
[1m[31mmmengine/dataset/__init__.py[0m:4: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96msampler[39;49;00m [94mimport[39;49;00m DefaultSampler, InfiniteSampler[90m[39;49;00m
[1m[31mmmengine/dataset/sampler.py[0m:9: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m get_dist_info, sync_random_seed[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m___________ ERROR collecting tests/test_model/test_averaged_model.py ___________[0m
[1m[31mtests/test_model/test_averaged_model.py[0m:8: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mmodel[39;49;00m [94mimport[39;49;00m (ExponentialMovingAverage, MomentumAnnealingEMA,[90m[39;49;00m
[1m[31mmmengine/model/__init__.py[0m:6: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mbase_model[39;49;00m [94mimport[39;49;00m BaseDataPreprocessor, BaseModel, ImgDataPreprocessor[90m[39;49;00m
[1m[31mmmengine/model/base_model/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mbase_model[39;49;00m [94mimport[39;49;00m BaseModel[90m[39;49;00m
[1m[31mmmengine/model/base_model/base_model.py[0m:9: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96moptim[39;49;00m [94mimport[39;49;00m OptimWrapper[90m[39;49;00m
[1m[31mmmengine/optim/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96moptimizer[39;49;00m [94mimport[39;49;00m (OPTIM_WRAPPER_CONSTRUCTORS, OPTIMIZERS,[90m[39;49;00m
[1m[31mmmengine/optim/optimizer/__init__.py[0m:9: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mzero_optimizer[39;49;00m [94mimport[39;49;00m ZeroRedundancyOptimizer[90m[39;49;00m
[1m[31mmmengine/optim/optimizer/zero_optimizer.py[0m:6: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m is_main_process[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m____________ ERROR collecting tests/test_model/test_base_module.py _____________[0m
[1m[31mtests/test_model/test_base_module.py[0m:14: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mmodel[39;49;00m [94mimport[39;49;00m BaseModule, ModuleDict, ModuleList, Sequential[90m[39;49;00m
[1m[31mmmengine/model/__init__.py[0m:6: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mbase_model[39;49;00m [94mimport[39;49;00m BaseDataPreprocessor, BaseModel, ImgDataPreprocessor[90m[39;49;00m
[1m[31mmmengine/model/base_model/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mbase_model[39;49;00m [94mimport[39;49;00m BaseModel[90m[39;49;00m
[1m[31mmmengine/model/base_model/base_model.py[0m:9: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96moptim[39;49;00m [94mimport[39;49;00m OptimWrapper[90m[39;49;00m
[1m[31mmmengine/optim/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96moptimizer[39;49;00m [94mimport[39;49;00m (OPTIM_WRAPPER_CONSTRUCTORS, OPTIMIZERS,[90m[39;49;00m
[1m[31mmmengine/optim/optimizer/__init__.py[0m:9: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mzero_optimizer[39;49;00m [94mimport[39;49;00m ZeroRedundancyOptimizer[90m[39;49;00m
[1m[31mmmengine/optim/optimizer/zero_optimizer.py[0m:6: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m is_main_process[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m____________ ERROR collecting tests/test_model/test_model_utils.py _____________[0m
[31mImportError while importing test module '/private/tmp/nix-build-python3.10-mmengine-0.7.3.drv-0/source/tests/test_model/test_model_utils.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/x1nk3q6shnsfqphmq2l27gf585wnpf1x-python3-3.10.11/lib/python3.10/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_model/test_model_utils.py:7: in <module>
    from torch.distributed import destroy_process_group, init_process_group
E   ImportError: cannot import name 'destroy_process_group' from 'torch.distributed' (/nix/store/7xb76wmvv64wdaa57v9xldhgygi2h47c-python3.10-torch-2.0.1/lib/python3.10/site-packages/torch/distributed/__init__.py)[0m
[31m[1m___________ ERROR collecting tests/test_model/test_test_aug_time.py ____________[0m
[1m[31mtests/test_model/test_test_aug_time.py[0m:7: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdataset[39;49;00m[04m[96m.[39;49;00m[04m[96mutils[39;49;00m [94mimport[39;49;00m pseudo_collate[90m[39;49;00m
[1m[31mmmengine/dataset/__init__.py[0m:4: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96msampler[39;49;00m [94mimport[39;49;00m DefaultSampler, InfiniteSampler[90m[39;49;00m
[1m[31mmmengine/dataset/sampler.py[0m:9: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m get_dist_info, sync_random_seed[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m_____ ERROR collecting tests/test_model/test_base_model/test_base_model.py _____[0m
[1m[31mtests/test_model/test_base_model/test_base_model.py[0m:11: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mmodel[39;49;00m [94mimport[39;49;00m BaseDataPreprocessor, BaseModel[90m[39;49;00m
[1m[31mmmengine/model/__init__.py[0m:6: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mbase_model[39;49;00m [94mimport[39;49;00m BaseDataPreprocessor, BaseModel, ImgDataPreprocessor[90m[39;49;00m
[1m[31mmmengine/model/base_model/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mbase_model[39;49;00m [94mimport[39;49;00m BaseModel[90m[39;49;00m
[1m[31mmmengine/model/base_model/base_model.py[0m:9: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96moptim[39;49;00m [94mimport[39;49;00m OptimWrapper[90m[39;49;00m
[1m[31mmmengine/optim/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96moptimizer[39;49;00m [94mimport[39;49;00m (OPTIM_WRAPPER_CONSTRUCTORS, OPTIMIZERS,[90m[39;49;00m
[1m[31mmmengine/optim/optimizer/__init__.py[0m:9: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mzero_optimizer[39;49;00m [94mimport[39;49;00m ZeroRedundancyOptimizer[90m[39;49;00m
[1m[31mmmengine/optim/optimizer/zero_optimizer.py[0m:6: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m is_main_process[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m_ ERROR collecting tests/test_model/test_base_model/test_data_preprocessor.py __[0m
[1m[31mtests/test_model/test_base_model/test_data_preprocessor.py[0m:7: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mmodel[39;49;00m [94mimport[39;49;00m BaseDataPreprocessor, ImgDataPreprocessor[90m[39;49;00m
[1m[31mmmengine/model/__init__.py[0m:6: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mbase_model[39;49;00m [94mimport[39;49;00m BaseDataPreprocessor, BaseModel, ImgDataPreprocessor[90m[39;49;00m
[1m[31mmmengine/model/base_model/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mbase_model[39;49;00m [94mimport[39;49;00m BaseModel[90m[39;49;00m
[1m[31mmmengine/model/base_model/base_model.py[0m:9: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96moptim[39;49;00m [94mimport[39;49;00m OptimWrapper[90m[39;49;00m
[1m[31mmmengine/optim/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96moptimizer[39;49;00m [94mimport[39;49;00m (OPTIM_WRAPPER_CONSTRUCTORS, OPTIMIZERS,[90m[39;49;00m
[1m[31mmmengine/optim/optimizer/__init__.py[0m:9: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mzero_optimizer[39;49;00m [94mimport[39;49;00m ZeroRedundancyOptimizer[90m[39;49;00m
[1m[31mmmengine/optim/optimizer/zero_optimizer.py[0m:6: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m is_main_process[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m____ ERROR collecting tests/test_model/test_wrappers/test_model_wrapper.py _____[0m
[1m[31mtests/test_model/test_wrappers/test_model_wrapper.py[0m:11: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m all_gather[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m______ ERROR collecting tests/test_optim/test_optimizer/test_optimizer.py ______[0m
[1m[31mtests/test_optim/test_optimizer/test_optimizer.py[0m:12: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m get_rank[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m__ ERROR collecting tests/test_optim/test_optimizer/test_optimizer_wrapper.py __[0m
[1m[31mtests/test_optim/test_optimizer/test_optimizer_wrapper.py[0m:15: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m all_gather[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m_ ERROR collecting tests/test_optim/test_optimizer/test_optimizer_wrapper_dict.py _[0m
[1m[31mtests/test_optim/test_optimizer/test_optimizer_wrapper_dict.py[0m:8: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96moptim[39;49;00m [94mimport[39;49;00m OptimWrapper, OptimWrapperDict[90m[39;49;00m
[1m[31mmmengine/optim/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96moptimizer[39;49;00m [94mimport[39;49;00m (OPTIM_WRAPPER_CONSTRUCTORS, OPTIMIZERS,[90m[39;49;00m
[1m[31mmmengine/optim/optimizer/__init__.py[0m:9: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mzero_optimizer[39;49;00m [94mimport[39;49;00m ZeroRedundancyOptimizer[90m[39;49;00m
[1m[31mmmengine/optim/optimizer/zero_optimizer.py[0m:6: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m is_main_process[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m____ ERROR collecting tests/test_optim/test_scheduler/test_lr_scheduler.py _____[0m
[1m[31mtests/test_optim/test_scheduler/test_lr_scheduler.py[0m:9: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96moptim[39;49;00m[04m[96m.[39;49;00m[04m[96mscheduler[39;49;00m [94mimport[39;49;00m (ConstantLR, CosineAnnealingLR,[90m[39;49;00m
[1m[31mmmengine/optim/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96moptimizer[39;49;00m [94mimport[39;49;00m (OPTIM_WRAPPER_CONSTRUCTORS, OPTIMIZERS,[90m[39;49;00m
[1m[31mmmengine/optim/optimizer/__init__.py[0m:9: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mzero_optimizer[39;49;00m [94mimport[39;49;00m ZeroRedundancyOptimizer[90m[39;49;00m
[1m[31mmmengine/optim/optimizer/zero_optimizer.py[0m:6: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m is_main_process[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m_ ERROR collecting tests/test_optim/test_scheduler/test_momentum_scheduler.py __[0m
[1m[31mtests/test_optim/test_scheduler/test_momentum_scheduler.py[0m:10: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96moptim[39;49;00m[04m[96m.[39;49;00m[04m[96mscheduler[39;49;00m [94mimport[39;49;00m (ConstantMomentum,[90m[39;49;00m
[1m[31mmmengine/optim/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96moptimizer[39;49;00m [94mimport[39;49;00m (OPTIM_WRAPPER_CONSTRUCTORS, OPTIMIZERS,[90m[39;49;00m
[1m[31mmmengine/optim/optimizer/__init__.py[0m:9: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mzero_optimizer[39;49;00m [94mimport[39;49;00m ZeroRedundancyOptimizer[90m[39;49;00m
[1m[31mmmengine/optim/optimizer/zero_optimizer.py[0m:6: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m is_main_process[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m___ ERROR collecting tests/test_optim/test_scheduler/test_param_scheduler.py ___[0m
[1m[31mtests/test_optim/test_scheduler/test_param_scheduler.py[0m:11: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96moptim[39;49;00m [94mimport[39;49;00m OptimWrapper[90m[39;49;00m
[1m[31mmmengine/optim/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96moptimizer[39;49;00m [94mimport[39;49;00m (OPTIM_WRAPPER_CONSTRUCTORS, OPTIMIZERS,[90m[39;49;00m
[1m[31mmmengine/optim/optimizer/__init__.py[0m:9: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mzero_optimizer[39;49;00m [94mimport[39;49;00m ZeroRedundancyOptimizer[90m[39;49;00m
[1m[31mmmengine/optim/optimizer/zero_optimizer.py[0m:6: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m is_main_process[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m________________ ERROR collecting tests/test_runner/test_amp.py ________________[0m
[1m[31mtests/test_runner/test_amp.py[0m:9: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mrunner[39;49;00m [94mimport[39;49;00m autocast[90m[39;49;00m
[1m[31mmmengine/runner/__init__.py[0m:4: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mcheckpoint[39;49;00m [94mimport[39;49;00m (CheckpointLoader, find_latest_checkpoint,[90m[39;49;00m
[1m[31mmmengine/runner/checkpoint.py[0m:16: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m get_dist_info[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m____________ ERROR collecting tests/test_runner/test_checkpoint.py _____________[0m
[1m[31mtests/test_runner/test_checkpoint.py[0m:17: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mrunner[39;49;00m[04m[96m.[39;49;00m[04m[96mcheckpoint[39;49;00m [94mimport[39;49;00m (CheckpointLoader,[90m[39;49;00m
[1m[31mmmengine/runner/__init__.py[0m:4: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mcheckpoint[39;49;00m [94mimport[39;49;00m (CheckpointLoader, find_latest_checkpoint,[90m[39;49;00m
[1m[31mmmengine/runner/checkpoint.py[0m:16: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m get_dist_info[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m___________ ERROR collecting tests/test_runner/test_log_processor.py ___________[0m
[1m[31mtests/test_runner/test_log_processor.py[0m:11: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mrunner[39;49;00m [94mimport[39;49;00m LogProcessor[90m[39;49;00m
[1m[31mmmengine/runner/__init__.py[0m:4: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mcheckpoint[39;49;00m [94mimport[39;49;00m (CheckpointLoader, find_latest_checkpoint,[90m[39;49;00m
[1m[31mmmengine/runner/checkpoint.py[0m:16: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m get_dist_info[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m_____________ ERROR collecting tests/test_runner/test_priority.py ______________[0m
[1m[31mtests/test_runner/test_priority.py[0m:4: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mrunner[39;49;00m [94mimport[39;49;00m Priority, get_priority[90m[39;49;00m
[1m[31mmmengine/runner/__init__.py[0m:4: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mcheckpoint[39;49;00m [94mimport[39;49;00m (CheckpointLoader, find_latest_checkpoint,[90m[39;49;00m
[1m[31mmmengine/runner/checkpoint.py[0m:16: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m get_dist_info[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m______________ ERROR collecting tests/test_runner/test_runner.py _______________[0m
[1m[31mtests/test_runner/test_runner.py[0m:20: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdataset[39;49;00m [94mimport[39;49;00m DefaultSampler, pseudo_collate[90m[39;49;00m
[1m[31mmmengine/dataset/__init__.py[0m:4: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96msampler[39;49;00m [94mimport[39;49;00m DefaultSampler, InfiniteSampler[90m[39;49;00m
[1m[31mmmengine/dataset/sampler.py[0m:9: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m get_dist_info, sync_random_seed[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m_____________ ERROR collecting tests/test_testing/test_compare.py ______________[0m
[31mImportError while importing test module '/private/tmp/nix-build-python3.10-mmengine-0.7.3.drv-0/source/tests/test_testing/test_compare.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/x1nk3q6shnsfqphmq2l27gf585wnpf1x-python3-3.10.11/lib/python3.10/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_testing/test_compare.py:5: in <module>
    import mmengine.testing as testing
mmengine/testing/__init__.py:6: in <module>
    from .runner_test_case import RunnerTestCase
mmengine/testing/runner_test_case.py:13: in <module>
    from torch.distributed import destroy_process_group
E   ImportError: cannot import name 'destroy_process_group' from 'torch.distributed' (/nix/store/7xb76wmvv64wdaa57v9xldhgygi2h47c-python3.10-torch-2.0.1/lib/python3.10/site-packages/torch/distributed/__init__.py)[0m
[31m[1m_________ ERROR collecting tests/test_testing/test_runner_test_case.py _________[0m
[31mImportError while importing test module '/private/tmp/nix-build-python3.10-mmengine-0.7.3.drv-0/source/tests/test_testing/test_runner_test_case.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/x1nk3q6shnsfqphmq2l27gf585wnpf1x-python3-3.10.11/lib/python3.10/importlib/__init__.py:126: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_testing/test_runner_test_case.py:7: in <module>
    from mmengine.testing import RunnerTestCase
mmengine/testing/__init__.py:6: in <module>
    from .runner_test_case import RunnerTestCase
mmengine/testing/runner_test_case.py:13: in <module>
    from torch.distributed import destroy_process_group
E   ImportError: cannot import name 'destroy_process_group' from 'torch.distributed' (/nix/store/7xb76wmvv64wdaa57v9xldhgygi2h47c-python3.10-torch-2.0.1/lib/python3.10/site-packages/torch/distributed/__init__.py)[0m
[31m[1m__________ ERROR collecting tests/test_visualizer/test_vis_backend.py __________[0m
[1m[31mtests/test_visualizer/test_vis_backend.py[0m:15: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mvisualization[39;49;00m [94mimport[39;49;00m (LocalVisBackend, MLflowVisBackend,[90m[39;49;00m
[1m[31mmmengine/visualization/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mvis_backend[39;49;00m [94mimport[39;49;00m (BaseVisBackend, LocalVisBackend, MLflowVisBackend,[90m[39;49;00m
[1m[31mmmengine/visualization/vis_backend.py[0m:18: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mhooks[39;49;00m[04m[96m.[39;49;00m[04m[96mlogger_hook[39;49;00m [94mimport[39;49;00m SUFFIX_TYPE[90m[39;49;00m
[1m[31mmmengine/hooks/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mcheckpoint_hook[39;49;00m [94mimport[39;49;00m CheckpointHook[90m[39;49;00m
[1m[31mmmengine/hooks/checkpoint_hook.py[0m:10: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m is_main_process, master_only[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[31m[1m__________ ERROR collecting tests/test_visualizer/test_visualizer.py ___________[0m
[1m[31mtests/test_visualizer/test_visualizer.py[0m:15: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mvisualization[39;49;00m [94mimport[39;49;00m Visualizer[90m[39;49;00m
[1m[31mmmengine/visualization/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mvis_backend[39;49;00m [94mimport[39;49;00m (BaseVisBackend, LocalVisBackend, MLflowVisBackend,[90m[39;49;00m
[1m[31mmmengine/visualization/vis_backend.py[0m:18: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mhooks[39;49;00m[04m[96m.[39;49;00m[04m[96mlogger_hook[39;49;00m [94mimport[39;49;00m SUFFIX_TYPE[90m[39;49;00m
[1m[31mmmengine/hooks/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mcheckpoint_hook[39;49;00m [94mimport[39;49;00m CheckpointHook[90m[39;49;00m
[1m[31mmmengine/hooks/checkpoint_hook.py[0m:10: in <module>
    [94mfrom[39;49;00m [04m[96mmmengine[39;49;00m[04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m is_main_process, master_only[90m[39;49;00m
[1m[31mmmengine/dist/__init__.py[0m:2: in <module>
    [94mfrom[39;49;00m [04m[96m.[39;49;00m[04m[96mdist[39;49;00m [94mimport[39;49;00m (all_gather_object, all_reduce, all_gather, all_reduce_dict,[90m[39;49;00m
[1m[31mmmengine/dist/dist.py[0m:26: in <module>
    [94mdef[39;49;00m [92m_get_reduce_op[39;49;00m(name: [96mstr[39;49;00m) -> torch_dist.ReduceOp:[90m[39;49;00m
[1m[31mE   AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'[0m
[33m=============================== warnings summary ===============================[0m
../../../../nix/store/ikdxjsjry16ibn6arr2s428j70syhyr8-python3.10-yapf-0.32.0/lib/python3.10/site-packages/yapf/yapflib/errors.py:16
  /nix/store/ikdxjsjry16ibn6arr2s428j70syhyr8-python3.10-yapf-0.32.0/lib/python3.10/site-packages/yapf/yapflib/errors.py:16: PendingDeprecationWarning: lib2to3 package is deprecated and may not be able to parse Python 3.10+
    from lib2to3.pgen2 import tokenize

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
[36m[1m=========================== short test summary info ============================[0m
[31mERROR[0m tests/test_analysis/test_print_helper.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_data/test_data_utils.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_dataset/test_base_dataset.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_dataset/test_sampler.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_dist/test_dist.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_dist/test_utils.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_evaluator/test_evaluator.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_evaluator/test_metric.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_hooks/test_checkpoint_hook.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_hooks/test_early_stopping_hook.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_hooks/test_ema_hook.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_hooks/test_empty_cache_hook.py
[31mERROR[0m tests/test_hooks/test_hook.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_hooks/test_iter_timer_hook.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_hooks/test_logger_hook.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_hooks/test_naive_visualization_hook.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_hooks/test_param_scheduler_hook.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_hooks/test_prepare_tta_hook.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_hooks/test_profiler_hook.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_hooks/test_runtime_info_hook.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_hooks/test_sampler_seed_hook.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_hooks/test_sync_buffers_hook.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_hub/test_hub.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_infer/test_infer.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_model/test_averaged_model.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_model/test_base_module.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_model/test_model_utils.py
[31mERROR[0m tests/test_model/test_test_aug_time.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_model/test_base_model/test_base_model.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_model/test_base_model/test_data_preprocessor.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_model/test_wrappers/test_model_wrapper.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_optim/test_optimizer/test_optimizer.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_optim/test_optimizer/test_optimizer_wrapper.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_optim/test_optimizer/test_optimizer_wrapper_dict.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_optim/test_scheduler/test_lr_scheduler.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_optim/test_scheduler/test_momentum_scheduler.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_optim/test_scheduler/test_param_scheduler.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_runner/test_amp.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_runner/test_checkpoint.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_runner/test_log_processor.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_runner/test_priority.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_runner/test_runner.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_testing/test_compare.py
[31mERROR[0m tests/test_testing/test_runner_test_case.py
[31mERROR[0m tests/test_visualizer/test_vis_backend.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
[31mERROR[0m tests/test_visualizer/test_visualizer.py - AttributeError: module 'torch.distributed' has no attribute 'ReduceOp'
!!!!!!!!!!!!!!!!!!! Interrupted: 46 errors during collection !!!!!!!!!!!!!!!!!!!
[31m================= [33m28 deselected[0m, [33m1 warning[0m, [31m[1m46 errors[0m[31m in 4.05s[0m[31m =================[0m
/nix/store/jnyskigl4m9l5i04bxnrk9s2p5by69hl-stdenv-darwin/setup: line 1607: pop_var_context: head of shell_variables not a function context

```
