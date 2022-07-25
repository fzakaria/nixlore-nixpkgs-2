From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Darwin sandbox breaks Go 1.18 vendor download
Date: Mon, 25 Jul 2022 23:27:19 +0000
Message-ID: <182889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182889
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build any Go package, in this example `hclfmt`

### Build log
```
go: downloading golang.org/x/crypto v0.0.0-20220517005047-85d78b3ac167
go: downloading github.com/zclconf/go-cty v1.8.0
go: downloading github.com/zclconf/go-cty-debug v0.0.0-20191215020915-b22d67c1ba0b
go: downloading github.com/spf13/pflag v1.0.2
go: downloading github.com/davecgh/go-spew v1.1.1
go: downloading github.com/apparentlymart/go-dump v0.0.0-20180507223929-23540a00eaa3
go: downloading github.com/google/go-cmp v0.3.1
go: downloading github.com/agext/levenshtein v1.2.1
go: downloading github.com/apparentlymart/go-textseg/v13 v13.0.0
go: downloading github.com/mitchellh/go-wordwrap v0.0.0-20150314170334-ad45545899c7
go: downloading github.com/go-test/deep v1.0.3
go: downloading github.com/kylelemons/godebug v0.0.0-20170820004349-d65d576e9348
go: downloading github.com/sergi/go-diff v1.0.0
go: downloading github.com/kr/pretty v0.1.0
github.com/hashicorp/hcl/v2 imports
        github.com/agext/levenshtein: github.com/agext/levenshtein@v1.2.1: Get "https://proxy.golang.org/github.com/agext/levenshtein/@v/v1.2.1.zip": x509: OSStatus -26276
github.com/hashicorp/hcl/v2 imports
        github.com/apparentlymart/go-textseg/v13/textseg: github.com/apparentlymart/go-textseg/v13@v13.0.0: Get "https://proxy.golang.org/github.com/apparentlymart/go-textseg/v13/@v/v13.0.0.zip": x509: OSStatus -26276
github.com/hashicorp/hcl/v2 imports
        github.com/mitchellh/go-wordwrap: github.com/mitchellh/go-wordwrap@v0.0.0-20150314170334-ad45545899c7: Get "https://proxy.golang.org/github.com/mitchellh/go-wordwrap/@v/v0.0.0-20150314170334-ad45545899c7.zip": x509: OSStatus -26276
github.com/hashicorp/hcl/v2 imports
        github.com/zclconf/go-cty/cty: github.com/zclconf/go-cty@v1.8.0: Get "https://proxy.golang.org/github.com/zclconf/go-cty/@v/v1.8.0.zip": x509: OSStatus -26276
github.com/hashicorp/hcl/v2 imports
        github.com/zclconf/go-cty/cty/convert: github.com/zclconf/go-cty@v1.8.0: Get "https://proxy.golang.org/github.com/zclconf/go-cty/@v/v1.8.0.zip": x509: OSStatus -26276
github.com/hashicorp/hcl/v2 imports
        github.com/zclconf/go-cty/cty/function: github.com/zclconf/go-cty@v1.8.0: Get "https://proxy.golang.org/github.com/zclconf/go-cty/@v/v1.8.0.zip": x509: OSStatus -26276
github.com/hashicorp/hcl/v2/cmd/hcldec imports
        github.com/spf13/pflag: github.com/spf13/pflag@v1.0.2: Get "https://proxy.golang.org/github.com/spf13/pflag/@v/v1.0.2.zip": x509: OSStatus -26276
github.com/hashicorp/hcl/v2/cmd/hcldec imports
        github.com/zclconf/go-cty/cty/function/stdlib: github.com/zclconf/go-cty@v1.8.0: Get "https://proxy.golang.org/github.com/zclconf/go-cty/@v/v1.8.0.zip": x509: OSStatus -26276
github.com/hashicorp/hcl/v2/cmd/hcldec imports
        github.com/zclconf/go-cty/cty/json: github.com/zclconf/go-cty@v1.8.0: Get "https://proxy.golang.org/github.com/zclconf/go-cty/@v/v1.8.0.zip": x509: OSStatus -26276
github.com/hashicorp/hcl/v2/cmd/hcldec imports
        golang.org/x/crypto/ssh/terminal: golang.org/x/crypto@v0.0.0-20220517005047-85d78b3ac167: Get "https://proxy.golang.org/golang.org/x/crypto/@v/v0.0.0-20220517005047-85d78b3ac167.zip": x509: OSStatus -26276
github.com/hashicorp/hcl/v2/cmd/hclspecsuite imports
        github.com/zclconf/go-cty-debug/ctydebug: github.com/zclconf/go-cty-debug@v0.0.0-20191215020915-b22d67c1ba0b: Get "https://proxy.golang.org/github.com/zclconf/go-cty-debug/@v/v0.0.0-20191215020915-b22d67c1ba0b.zip": x509: OSStatus -26276
github.com/hashicorp/hcl/v2/gohcl imports
        github.com/zclconf/go-cty/cty/gocty: github.com/zclconf/go-cty@v1.8.0: Get "https://proxy.golang.org/github.com/zclconf/go-cty/@v/v1.8.0.zip": x509: OSStatus -26276
github.com/hashicorp/hcl/v2/hclwrite imports
        github.com/google/go-cmp/cmp: github.com/google/go-cmp@v0.3.1: Get "https://proxy.golang.org/github.com/google/go-cmp/@v/v0.3.1.zip": x509: OSStatus -26276
github.com/hashicorp/hcl/v2 tested by
        github.com/hashicorp/hcl/v2.test imports
        github.com/davecgh/go-spew/spew: github.com/davecgh/go-spew@v1.1.1: Get "https://proxy.golang.org/github.com/davecgh/go-spew/@v/v1.1.1.zip": x509: OSStatus -26276
github.com/hashicorp/hcl/v2/hcldec tested by
        github.com/hashicorp/hcl/v2/hcldec.test imports
        github.com/apparentlymart/go-dump/dump: github.com/apparentlymart/go-dump@v0.0.0-20180507223929-23540a00eaa3: Get "https://proxy.golang.org/github.com/apparentlymart/go-dump/@v/v0.0.0-20180507223929-23540a00eaa3.zip": x509: OSStatus -26276
github.com/hashicorp/hcl/v2/hclsyntax tested by
        github.com/hashicorp/hcl/v2/hclsyntax.test imports
        github.com/go-test/deep: github.com/go-test/deep@v1.0.3: Get "https://proxy.golang.org/github.com/go-test/deep/@v/v1.0.3.zip": x509: OSStatus -26276
github.com/hashicorp/hcl/v2/hclsyntax tested by
        github.com/hashicorp/hcl/v2/hclsyntax.test imports
        github.com/kr/pretty: github.com/kr/pretty@v0.1.0: Get "https://proxy.golang.org/github.com/kr/pretty/@v/v0.1.0.zip": x509: OSStatus -26276
github.com/hashicorp/hcl/v2/hclsyntax tested by
        github.com/hashicorp/hcl/v2/hclsyntax.test imports
        github.com/kylelemons/godebug/pretty: github.com/kylelemons/godebug@v0.0.0-20170820004349-d65d576e9348: Get "https://proxy.golang.org/github.com/kylelemons/godebug/@v/v0.0.0-20170820004349-d65d576e9348.zip": x509: OSStatus -26276
github.com/hashicorp/hcl/v2/hclwrite tested by
        github.com/hashicorp/hcl/v2/hclwrite.test imports
        github.com/sergi/go-diff/diffmatchpatch: github.com/sergi/go-diff@v1.0.0: Get "https://proxy.golang.org/github.com/sergi/go-diff/@v/v1.0.0.zip": x509: OSStatus -26276
github.com/hashicorp/hcl/v2/integrationtest tested by
        github.com/hashicorp/hcl/v2/integrationtest.test imports
        github.com/google/go-cmp/cmp/cmpopts: github.com/google/go-cmp@v0.3.1: Get "https://proxy.golang.org/github.com/google/go-cmp/@v/v0.3.1.zip": x509: OSStatus -26276
```

### Additional context

This does not happen with Go 1.17 (sandbox enabled or disabled), or when the sandbox is disabled. The OSError (apparently) corresponds to `errSecInternal`, which is in `Security.framework`.

### Notify maintainers

@NixOS/golang, cc @NixOS/darwin-maintainers

### Metadata

Nixpkgs commit 63eb0b66b74b99e79dafd8ee4fa87d439f05fdf1, on aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182889
