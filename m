From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Terraform B2 provider is broken: malformed module path "command-line-arguments": missing dot in first path element
Date: Sun, 12 Jun 2022 23:29:24 +0000
Message-ID: <177432.c1153322085@nixpkgs.nixlore.dev>
In-Reply-To: <177432@nixpkgs.nixlore.dev>
References: <177432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177432#issuecomment-1153322085
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely to be this:

> https://github.com/Backblaze/terraform-provider-b2
> The provider is written in go, but it uses official [B2 python SDK](https://github.com/Backblaze/b2-sdk-python/) embedded into the binary.

The overrides that we will need to use to build this in `nixpkgs` with our current provider model will be rather non-trivial and make it the most complicated provider that we package.

TBH I'd rather remove the `b2` from `nixpkgs` and point people to [nixpkgs-terraform-providers-bin](https://github.com/numtide/nixpkgs-terraform-providers-bin/blob/master/providers/Backblaze/b2/default.nix) as an alternative.

cc @zimbatm
