From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.accelerate: 0.19.0 -> 0.21.0
Date: Tue, 01 Aug 2023 02:58:32 +0000
Message-ID: <245802.c1659489873@nixpkgs.nixlore.dev>
In-Reply-To: <245802@nixpkgs.nixlore.dev>
References: <245802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245802#issuecomment-1659489873
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here is the failure on darwin
```
  >     return func(data, *args, **kwargs)
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_state_checkpointing.py::CheckpointTest::test_can_resume_training - RuntimeError: torch_shm_manager at "/nix/store/8l1xa08wbcf7rlksk7c1xmwrqwxz...
       > FAILED tests/test_state_checkpointing.py::CheckpointTest::test_can_resume_training_with_folder - RuntimeError: torch_shm_manager at "/nix/store/8l1xa08wbcf7rlksk7c1xmwrqwxz...
       > FAILED tests/test_state_checkpointing.py::CheckpointTest::test_with_scheduler - RuntimeError: torch_shm_manager at "/nix/store/8l1xa08wbcf7rlksk7c1xmwrqwxz...
       > = 3 failed, 90 passed, 106 skipped, 10 deselected, 4 warnings in 70.98s (0:01:10) =
       > /nix/store/zrm711fiq97106vl9skqbm3wjd8zb7dr-stdenv-darwin/setup: line 1607: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/bf2q58j2d0xn1anq8pz4b4nb8by0qqi8-python3.10-accelerate-0.21.0.drv'.
```
(this is for x86_64 darwin, but I suspect it should be the same for aarch64.)
Should we just disable those tests for darwin ?
