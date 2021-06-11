From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: 0.13.1 -> 0.14.0
Date: Fri, 11 Jun 2021 10:10:35 +0000
Message-ID: <125655.c859470518@nixpkgs.nixlore.dev>
In-Reply-To: <125655@nixpkgs.nixlore.dev>
References: <125655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125655#issuecomment-859470518
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've learned a bit more
the `rdkafka/dynamic_linking` feature that I thought was an old flag that had been removed is not a vector feature flag but a flag for a dependency.
the syntax with a slash enables you to pass specific feature flag to dependencies.
I put it back again, it seemed to be the cause of the failure for linux x86_64 and AArch64.

Regarding the failing tests. I'm trying just disabling the tests for darwin. I want to check with the ci if the tests pass for linux.

Regarding the dev-dependency compilation failure. I've put a comment but here is the gist of it.

on of the dev-dependency of vector is httpmock, which in turns depends on isahc which depends on curl-sys enabling http2 feature. I tried passing specific features,, but you can't pass feature flags to dependencies of depencies.
I tried
- `curl-sys/force-system-lib-on-osx` but that doesn't work since curl-sys is not a direct dependency of vector.
- `httpmock/isahc/curl-sys/force-system-lib-on-osx` but that doesn't work since you can't have slashes after a slash inside a feature.

Another possibily I thought, could be to override the cargo.toml of one of the dependency with a patch.
If the tests pass on other platform than darwin, then I would like to avoid that.
