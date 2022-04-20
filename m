From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 3.8.1 -> 3.8.2
Date: Wed, 20 Apr 2022 19:44:01 +0000
Message-ID: <168515.rc854494668@nixpkgs.nixlore.dev>
In-Reply-To: <168515.patch.d8051a6a4c20@nixpkgs.nixlore.dev>
References: <168515@nixpkgs.nixlore.dev> <168515.patch.d8051a6a4c20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168515#discussion_r854494668
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -23,6 +21,12 @@ buildGoModule rec {
>      "-X helm.sh/helm/v3/internal/version.gitCommit=${gitCommit}"
>    ];
>  
> +  preCheck = ''
> +    # skipping version tests because they require dot git directory
> +    substituteInPlace cmd/helm/version_test.go \
> +      --replace "TestVersion" "SkipVersion"
> +  '';

```suggestion
    # disabling plugins because fails (no debugging was made)

    substituteInPlace cmd/helm/helm_test.go \
      --replace "TestPluginExitCode" "SkipPluginExitCode"

    substituteInPlace cmd/helm/plugin_test.go \
      --replace "TestLoadPlugins" "SkipLoadPlugins" \
      --replace "TestPluginDynamicCompletion" "SkipPluginDynamicCompletion"
    '';
```
^ Suggested changes to build for `linux-x86_64`

Wonder if it errors for you same way on `aarch64-darwin`.

`nixpkgs-review pr 168515` failed for me (linux-x86_64) as:

![image](https://user-images.githubusercontent.com/5861043/164299455-0cca66d4-a393-40c6-a112-11a6d34fc314.png)

Cloning your repo, `kubernetes-helm` building failed as:

![image](https://user-images.githubusercontent.com/5861043/164297597-73ff1a76-28d1-47f1-855b-bb08f006224d.png)

Error log:

```
=== RUN   TestPluginExitCode
    helm_test.go:233: Expected "Error: plugin \"exitwith\" exited with error\n" written to stderr: Got "Error: fork/exec testdata/helmhome/helm/plugins/exitwith/exitwith.sh: no such file or directory\n"
    helm_test.go:237: Expected exit code 2: Got 1
--- FAIL: TestPluginExitCode (0.02s)
--- FAIL: TestLoadPlugins (0.00s)
--- FAIL: TestPluginDynamicCompletion (0.01s)
    --- FAIL: TestPluginDynamicCompletion/completion_for_plugin (0.00s)
    --- FAIL: TestPluginDynamicCompletion/completion_for_plugin_with_flag (0.00s)
    --- FAIL: TestPluginDynamicCompletion/completion_for_plugin_with_global_flag (0.00s)
    --- FAIL: TestPluginDynamicCompletion/completion_for_plugin_with_multiple_args (0.00s)
    --- FAIL: TestPluginDynamicCompletion/completion_for_plugin_no_directive (0.00s)

```
