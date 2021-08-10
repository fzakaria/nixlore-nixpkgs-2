From: "Myaats" <Myaats@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: fix support for abrmd
Date: Tue, 10 Aug 2021 16:14:02 +0000
Message-ID: <133395.c896126186@nixpkgs.nixlore.dev>
In-Reply-To: <133395@nixpkgs.nixlore.dev>
References: <133395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133395#issuecomment-896126186
X-GitHub-Login: Myaats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr -p tpm2-tools -p tpm2-abrmd 133395` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- tpm2-abrmd
- tpm2-tools

The tabrmd loader seems to be functional again, as I cannot access the tpm directly due to udev unless I add a rule for it.
```shell
[nix-shell:~/.cache/nixpkgs-review/pr-133395-5]$ echo $TPM2TOOLS_TCTI 
tabrmd:bus_name=com.intel.tss2.Tabrmd

[nix-shell:~/.cache/nixpkgs-review/pr-133395-5]$ tpm2_selftest 

[nix-shell:~/.cache/nixpkgs-review/pr-133395-5]$ tpm2_getrandom --hex 8
8d24370334b442d9
```
And the patch seems fine :+1:
