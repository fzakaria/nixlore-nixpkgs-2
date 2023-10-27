From: "karthink" <karthink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_ollama_0.0.17_=E2=86=92_0.0.19_(added_GPU_s?= =?utf-8?q?upport)?=
Date: Fri, 27 Oct 2023 22:37:33 +0000
Message-ID: <255934.c1783582123@nixpkgs.nixlore.dev>
In-Reply-To: <255934@nixpkgs.nixlore.dev>
References: <255934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255934#issuecomment-1783582123
X-GitHub-Login: karthink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot get newer versions of Ollama to build even without GPU support.  Specifically, adding the `go generate ./...` step (which is now required) as a  `preBuild` step causes the build to error with the following messages:

```sh
error: builder for '/nix/store/2wxs5jhzxaza47xlj43j4rh4pxrw2pya-ollama-0.1.5.drv' failed with exit code 1;
       last 10 log lines:
       >   golang.org/x/sys@v0.11.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
       >   golang.org/x/term@v0.10.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
       >  golang.org/x/text@v0.10.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
       >  google.golang.org/protobuf@v1.30.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
       >         gopkg.in/yaml.v3@v3.0.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
       >
       >   To ignore the vendor directory, use -mod=readonly or -mod=mod.
       >         To sync the vendor directory, run:
       >             go mod vendor
       > /nix/store/bbxdw4rgwwl3gnajri82yidr1nlsfskf-stdenv-linux/setup: line 144: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/2wxs5jhzxaza47xlj43j4rh4pxrw2pya-ollama-0.1.5.drv'.
```

When I additionally add `go mod vendor` to `preBuild`, it errors differently:

```sh
error: builder for '/nix/store/ni91yrj7hmfj7cg9r735df36kxnrfm2x-ollama-0.1.5.drv' failed with exit code 1;
       last 10 log lines:
       >   github.com/mitchellh/colorstring: module lookup disabled by GOPROXY=off
       > go: github.com/jmorganca/ollama/server imports
       >        github.com/gin-contrib/cors: module lookup disabled by GOPROXY=off
       > go: github.com/jmorganca/ollama/server imports
       >     github.com/gin-gonic/gin: module lookup disabled by GOPROXY=off
       > go: github.com/jmorganca/ollama/server imports
       >        golang.org/x/exp/slices: module lookup disabled by GOPROXY=off
       > go: github.com/jmorganca/ollama/server imports
       >         golang.org/x/sync/errgroup: module lookup disabled by GOPROXY=off
       > /nix/store/bbxdw4rgwwl3gnajri82yidr1nlsfskf-stdenv-linux/setup: line 144: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/ni91yrj7hmfj7cg9r735df36kxnrfm2x-ollama-0.1.5.drv'.
```

I'm not familiar with the Go build process (I mean even without Nix) so I'm not sure what I'm doing wrong.
