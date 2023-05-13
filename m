From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel_6: 6.1.2 -> 6.2.0
Date: Sat, 13 May 2023 00:29:27 +0000
Message-ID: <231439.c1546467559@nixpkgs.nixlore.dev>
In-Reply-To: <231439@nixpkgs.nixlore.dev>
References: <231439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231439#issuecomment-1546467559
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure is from `bazel-watcher`, not sure it makes sense to build `bazel-watcher` as a downstream derivation in each of the bazel versions now that we fix the bazel version for each `buildBazelPackage`, no point in having `bazel-watcher` built with `bazel_5` be considered a downstream of `bazel_6`:

```
error: builder for '/nix/store/6qvvq4hm2g28kxa24p4gyrd09k12kdrb-bazel-5.4.1.drv' failed with exit code 1;
       last 10 log lines:
       > ERROR: /private/var/tmp/_bazel__nixbld2/52d7a38303c0930ad04dc2487de1839f/external/remote_java_tools/BUILD:432:11: Compiling java_tools/src/tools/singlejar/combiners.cc failed: The include path '/nix/store/v6f6y9mwmqj9v1jffiy4g96ili4pj5la-python3-3.10.11/include' references a path outside of the execution root.
       > ERROR: /private/var/tmp/_bazel__nixbld2/52d7a38303c0930ad04dc2487de1839f/external/remote_java_tools/BUILD:536:11: Compiling java_tools/src/tools/singlejar/output_jar.cc failed: The include path '/nix/store/v6f6y9mwmqj9v1jffiy4g96ili4pj5la-python3-3.10.11/include' references a path outside of the execution root.
       > ERROR: /private/var/tmp/_bazel__nixbld2/52d7a38303c0930ad04dc2487de1839f/external/remote_java_tools/BUILD:175:11: Compiling java_tools/ijar/zip.cc failed: The include path '/nix/store/v6f6y9mwmqj9v1jffiy4g96ili4pj5la-python3-3.10.11/include' references a path outside of the execution root.
       > [92 / 166] [Prepa] Compiling java_tools/zlib/compress.c ... (6 actions, 0 running)
       > Target //src/tools/execlog:parser_deploy.jar failed to build
       > INFO: Elapsed time: 18.663s, Critical Path: 0.27s
       > INFO: 3 processes: 3 internal.
       > FAILED: Build did NOT complete successfully
       > FAILED: Build did NOT complete successfully
       > 
       For full logs, run 'nix log /nix/store/6qvvq4hm2g28kxa24p4gyrd09k12kdrb-bazel-5.4.1.drv'.
```
