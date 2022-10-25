From: "Trundle" <Trundle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Build `pulumi` binary and packages from source
Date: Tue, 25 Oct 2022 16:26:35 +0000
Message-ID: <196945.c1290831762@nixpkgs.nixlore.dev>
In-Reply-To: <196945@nixpkgs.nixlore.dev>
References: <196945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196945#issuecomment-1290831762
X-GitHub-Login: Trundle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `pulumi` tests are failing for me on linux, I think because they're timing out after 10 minutes:
> 
> ```
> panic: test timed out after 10m0s
> ```

Pulumi tries to download plugins (with a few retries on failure) and due to sandboxing, that failed. While not fatal, the time it takes to run the tests increases significantly. As Pulumi doesn't try to download plugins if it thinks they are installed, we now create some dummy executables so Pulumi thinks the plugins used in tests are already installed: https://github.com/NixOS/nixpkgs/blob/58cbc6c6358d0d05a53b5e8a7778c33adcf1288e/pkgs/tools/admin/pulumi/default.nix#L49-L56
