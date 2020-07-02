From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 13.0.6-ee -> 13.1.2-ee
Date: Thu, 02 Jul 2020 15:43:41 +0000
Message-ID: <92057.c653082215@nixpkgs.nixlore.dev>
In-Reply-To: <92057@nixpkgs.nixlore.dev>
References: <92057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92057#issuecomment-653082215
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This currently fails with `gitlab-shell`:

```
# gitlab.com/gitlab-org/gitlab-shell/internal/handler
go/src/gitlab.com/gitlab-org/gitlab-shell/internal/handler/exec.go:94:55: cannot use grpccorrelation.StreamClientCorrelationInterceptor(grpccorrelation.WithClientName(executable.GitlabShell)) (type "gitlab.com/gitlab-org/labkit/vendor/google.golang.org/grpc".StreamClientInterceptor) as type "google.golang.org/grpc".StreamClientInterceptor in argument to "google.golang.org/grpc".WithStreamInterceptor
go/src/gitlab.com/gitlab-org/gitlab-shell/internal/handler/exec.go:99:54: cannot use grpccorrelation.UnaryClientCorrelationInterceptor(grpccorrelation.WithClientName(executable.GitlabShell)) (type "gitlab.com/gitlab-org/labkit/vendor/google.golang.org/grpc".UnaryClientInterceptor) as type "google.golang.org/grpc".UnaryClientInterceptor in argument to "google.golang.org/grpc".WithUnaryInterceptor
builder for '/nix/store/jra41xhmc53y68n9l6ir44zzwi0b8mdv-gitlab-shell-13.3.0.drv' failed with exit code 1
error: build of '/nix/store/jra41xhmc53y68n9l6ir44zzwi0b8mdv-gitlab-shell-13.3.0.drv' failed
```
