From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] process-cpp: init at unstable-2021-05-11
Date: Tue, 27 Dec 2022 16:22:43 +0000
Message-ID: <207839.rc1057771941@nixpkgs.nixlore.dev>
In-Reply-To: <207839.patch.16fe46f48e6a@nixpkgs.nixlore.dev>
References: <207839@nixpkgs.nixlore.dev> <207839.patch.16fe46f48e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207839#discussion_r1057771941
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/process-cpp/default.nix b/pkgs/development/libraries/process-cpp/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    owner = "ubports";
> +    repo = "development/core/lib-cpp/process-cpp";
> +    rev = "ee6d99a3278343f5fdcec7ed3dad38763e257310";
> +    sha256 = "sha256-jDYXKCzrg/ZGFC2xpyfkn/f7J3t0cdOwHK2mLlYWNN0=";
> +  };
> +
> +  postPatch = ''
> +    # Disable tests, seem to fail on NixOS

I think this should elaborate abit on why the tests are failing, and that not doing this will cause a dependency on some additional dependencies even if they end up going unused.
```suggestion
    # Excludes tests from tainting nativeBuildInputs with their dependencies when not being run
    # Tests fail upon verifying OOM score adjustment via /proc/<pid>/oom_score
    # [ RUN      ] LinuxProcess.adjusting_proc_oom_score_adj_works
    # /build/source/tests/linux_process_test.cpp:83: Failure
    # Value of: is_approximately_equal(oom_score.value, core::posix::linux::proc::process::OomScoreAdj::max_value())
    #   Actual: false (333 > 10)
    # Expected: true
```
