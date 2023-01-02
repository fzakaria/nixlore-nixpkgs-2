From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-22.11] linux: enable AMD SME, SEV, SEV-SE, SEV-SNP on x86_64
Date: Mon, 02 Jan 2023 01:36:38 +0000
Message-ID: <204106.c1368599942@nixpkgs.nixlore.dev>
In-Reply-To: <204106@nixpkgs.nixlore.dev>
References: <204106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204106#issuecomment-1368599942
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW this makes 5.15 build fail with `structuredExtraConfig` and `ignoreConfigErrors = false;` overrides with a 

```
error: unused option: KVM_AMD_SEV
```

I haven’t looked too deeply into which option exactly makes it fail, but I suspect it may be `KVM_AMD = mkForce yes`, or the change might be outright wrong.
