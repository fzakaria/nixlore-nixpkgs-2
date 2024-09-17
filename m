From: "cor" <cor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disable test timeouts in meson check globally
Date: Tue, 17 Sep 2024 17:28:58 +0000
Message-ID: <247024.c2356508824@nixpkgs.nixlore.dev>
In-Reply-To: <247024@nixpkgs.nixlore.dev>
References: <247024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247024#issuecomment-2356508824
X-GitHub-Login: cor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tip for those who struggle with this, it appears that the timeouts happen when you `nix build` a bigger package/nixosConfiguration because your computer is compiling a lot of things at once. A workaround for this is to build the derivation that triggers the timeout in isolation. For example, if you see

```
error: builder for '/nix/store/ph1h78hg21av397ksi56jz4cxycklrh7-p11-kit-0.25.0.drv' failed with exit code 2;
       last 10 log lines:
       >
       >
       > Ok:                 56
       > Expected Fail:      0
       > Fail:               0
       > Unexpected Pass:    0
       > Skipped:            0
       > Timeout:            2
       >
       > Full log written to /private/tmp/nix-build-p11-kit-0.25.0.drv-3/source/build/meson-logs/testlog.txt
       For full logs, run 'nix log /nix/store/ph1h78hg21av397ksi56jz4cxycklrh7-p11-kit-0.25.0.drv'.
```

Then you can fix it by running:

```sh
nix-build /nix/store/ph1h78hg21av397ksi56jz4cxycklrh7-p11-kit-0.25.0.drv
```
**(Note the hyphen! `nix-build` rather than `nix build`)**

Wait for that to complete, and then re-run your original command
