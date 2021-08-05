From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.datadog: 2.7.0 -> 3.2.0
Date: Thu, 05 Aug 2021 09:48:52 +0000
Message-ID: <104310.c893321876@nixpkgs.nixlore.dev>
In-Reply-To: <104310@nixpkgs.nixlore.dev>
References: <104310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104310#issuecomment-893321876
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this on nixpkgs master, squashed and reworded the commits to match CONTRIBUTING.md, and bumped the package to the latest release, 3.2.0.

It seems their `vendor/` folder is somewhat wrong, I get the following with `vendorSha256` set to `null`:

```
❯ nix-build -A terraform-providers.datadog
these derivations will be built:
  /nix/store/gcz7hrfsp1q9dfzxs0q1nri0s5a3726x-terraform-provider-datadog-3.2.0.drv
building '/nix/store/gcz7hrfsp1q9dfzxs0q1nri0s5a3726x-terraform-provider-datadog-3.2.0.drv'...
unpacking sources
unpacking source archive /nix/store/xbnn1i71bfqnbpvlfwvn1fiwd71ygj5g-source
source root is source
patching sources
configuring
building
Building subPackage ./.
go: inconsistent vendoring in /build/source:
        github.com/DataDog/datadog-api-client-go@v1.2.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/DataDog/datadog-go@v3.6.0+incompatible: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/cenkalti/backoff@v2.2.1+incompatible: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/dnaeon/go-vcr@v1.0.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/fatih/color@v1.9.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/google/uuid@v1.2.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/hashicorp/go-cleanhttp@v0.5.2: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/hashicorp/go-cty@v1.4.1-0.20200414143053-d3edf31b6320: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/hashicorp/go-uuid@v1.0.2: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/hashicorp/terraform-plugin-docs@v0.4.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/hashicorp/terraform-plugin-sdk/v2@v2.7.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/jonboulle/clockwork@v0.1.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/opentracing/opentracing-go@v1.2.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/philhofer/fwd@v1.0.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/zorkian/go-datadog-api@v2.30.0+incompatible: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        golang.org/x/net@v0.0.0-20210405180319-a5a99cb37ef4: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        golang.org/x/sys@v0.0.0-20210510120138-977fb7262007: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        golang.org/x/time@v0.0.0-20200416051211-89c76fbcd5d1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        gopkg.in/DataDog/dd-trace-go.v1@v1.30.0-rc.1.0.20210420124628-f63633f38e8f: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/hashicorp/terraform-plugin-docs@v0.4.0: is replaced in go.mod, but not marked as replaced in vendor/modules.txt
        gopkg.in/DataDog/dd-trace-go.v1: is replaced in go.mod, but not marked as replaced in vendor/modules.txt

        To ignore the vendor directory, use -mod=readonly or -mod=mod.
        To sync the vendor directory, run:
                go mod vendor
builder for '/nix/store/gcz7hrfsp1q9dfzxs0q1nri0s5a3726x-terraform-provider-datadog-3.2.0.drv' failed with exit code 1
error: build of '/nix/store/gcz7hrfsp1q9dfzxs0q1nri0s5a3726x-terraform-provider-datadog-3.2.0.drv' failed
```

So I also added the `vendorSha256`, and got it to compile :-)
