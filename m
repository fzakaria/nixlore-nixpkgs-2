From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-iam-authenticator: 0.5.2 -> 0.5.3
Date: Wed, 09 Jun 2021 09:42:41 +0000
Message-ID: <126335.c857549561@nixpkgs.nixlore.dev>
In-Reply-To: <126335@nixpkgs.nixlore.dev>
References: <126335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126335#issuecomment-857549561
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Looks to me like there's some inconsistent vendoring going on though, maybe upstream messed up their vendor dir/go.mod?

```
go: inconsistent vendoring in /build/source:
        github.com/aws/aws-sdk-go@v1.37.1: is explicitly required in go.mod, but vendor/modules.txt indicates github.com/aws/aws-sdk-go@v1.30.0

        To ignore the vendor directory, use -mod=readonly or -mod=mod.
        To sync the vendor directory, run:
                go mod vendor
error: builder for '/nix/store/nbvq1cmkw4qcxgrq0d9glzyizyia8g68-aws-iam-authenticator-0.5.3.drv' failed with exit code 1;
       last 10 log lines:
       > patching sources
       > configuring
       > building
       > Building subPackage ./cmd/aws-iam-authenticator
       > go: inconsistent vendoring in /build/source:
       >    github.com/aws/aws-sdk-go@v1.37.1: is explicitly required in go.mod, but vendor/modules.txt indicates github.com/aws/aws-sdk-go@v1.30.0
       >
       >       To ignore the vendor directory, use -mod=readonly or -mod=mod.
       >         To sync the vendor directory, run:
       >             go mod vendor
 ```
