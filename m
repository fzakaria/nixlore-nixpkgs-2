From: "yihuang" <yihuang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildGoPackage` don't support multiple major version of a package
Date: Fri, 25 Sep 2020 03:06:18 +0000
Message-ID: <98604.c698694631@nixpkgs.nixlore.dev>
In-Reply-To: <98604@nixpkgs.nixlore.dev>
References: <98604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98604#issuecomment-698694631
X-GitHub-Login: yihuang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's also problematic how `buildGoPackage` handles submodule.
Take this [repo](https://github.com/yihuang/test-golang-module-major-version) as example, there's a root module, also a `sub` module.
when you `go get github.com/yihuang/test-golang-module-major-version`, it only gets the `go.mod` and `a.go` in root directory, removed the ignored the `sub` directory, when you `go get github.com/yihuang/test-golang-module-major-version/sub`, you get the `sub` module, but not the root module, and you can have different versions for root and sub modules.
Also, you can combine submodule and major version like this: `github.com/yihuang/test-golang-module-major-version/sub/v2`, I think you can't express this in current `goDeps`.
