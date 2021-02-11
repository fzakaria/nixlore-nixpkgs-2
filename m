From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tektoncd-cli: cleanup
Date: Thu, 11 Feb 2021 13:49:36 +0000
Message-ID: <112755.rc574514132@nixpkgs.nixlore.dev>
In-Reply-To: <112755.rc574424417@nixpkgs.nixlore.dev>
References: <112755@nixpkgs.nixlore.dev> <112755.rc574424417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112755#discussion_r574514132
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tektoncd-cli/default.nix b/pkgs/applications/networking/cluster/tektoncd-cli/default.nix
> @@ -13,35 +13,39 @@ buildGoModule rec {
> [...]
> +  ];
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> -  buildPhase = ''
> -    make bin/tkn
> +  checkPhase = ''
> +    make test-unit

`rm -rf third_party` lets it run pretty well. Hitting a couple failing tests with the version

Should I sed `Client version: dev` -> `Client version: 0.16.0` ?

Alternatively I could update the golden files then testing it matches the golden files, but that seems useless

```
=== RUN   TestGetVersions/empty_deployment_items
    version_test.go:231: assertion failed:
        --- expected
        +++ actual
        @@ -1,3 +1,3 @@
        -Client version: dev
        +Client version: 0.16.0
         Pipeline version: unknown, pipeline controller may be installed in another namespace please use tkn version -n {namespace}



        You can run 'go test . -test.update-golden' to automatically update testdata/TestGetVersions-empty_deployment_items.golden to the new expected value.'

=== RUN   TestGetVersions/deployment_only_with_pipeline_installed
    version_test.go:231: assertion failed:
        --- expected
        +++ actual
        @@ -1,3 +1,3 @@
        -Client version: dev
        +Client version: 0.16.0
         Pipeline version: v0.10.0



        You can run 'go test . -test.update-golden' to automatically update testdata/TestGetVersions-deployment_only_with_pipeline_installed.golden to the new expected value.'

=== RUN   TestGetVersions/deployment_with_pipeline_and_triggers_installed
    version_test.go:231: assertion failed:
        --- expected
        +++ actual
        @@ -1,3 +1,3 @@
        -Client version: dev
        +Client version: 0.16.0
         Pipeline version: v0.10.0
         Triggers version: v0.5.0


        You can run 'go test . -test.update-golden' to automatically update testdata/TestGetVersions-deployment_with_pipeline_and_triggers_installed.golden to the new expected value.'

=== RUN   TestGetVersions/deployment_with_pipeline_and_dashboard_installed
    version_test.go:231: assertion failed:
        --- expected
        +++ actual
        @@ -1,3 +1,3 @@
        -Client version: dev
        +Client version: 0.16.0
         Pipeline version: v0.10.0
         Dashboard version: v0.7.0


        You can run 'go test . -test.update-golden' to automatically update testdata/TestGetVersions-deployment_with_pipeline_and_dashboard_installed.golden to the new expected value.'

=== RUN   TestGetVersions/deployment_with_pipeline,_triggers_and_dashboard_installed
    version_test.go:231: assertion failed:
        --- expected
        +++ actual
        @@ -1,3 +1,3 @@
        -Client version: dev
        +Client version: 0.16.0
         Pipeline version: v0.10.0
         Triggers version: v0.5.0


        You can run 'go test . -test.update-golden' to automatically update testdata/TestGetVersions-deployment_with_pipeline,_triggers_and_dashboard_installed.golden to the new expected value.'

--- FAIL: TestGetVersions (0.00s)
    --- FAIL: TestGetVersions/empty_deployment_items (0.00s)
    --- FAIL: TestGetVersions/deployment_only_with_pipeline_installed (0.00s)
    --- FAIL: TestGetVersions/deployment_with_pipeline_and_triggers_installed (0.00s)
    --- FAIL: TestGetVersions/deployment_with_pipeline_and_dashboard_installed (0.00s)
    --- FAIL: TestGetVersions/deployment_with_pipeline,_triggers_and_dashboard_installed (0.00s)
```
