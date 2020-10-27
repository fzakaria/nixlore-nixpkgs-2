From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostctl: init at 1.0.14
Date: Tue, 27 Oct 2020 13:53:08 +0000
Message-ID: <100048.rc512710011@nixpkgs.nixlore.dev>
In-Reply-To: <100048.rc512350902@nixpkgs.nixlore.dev>
References: <100048@nixpkgs.nixlore.dev> <100048.rc512350902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100048#discussion_r512710011
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/hostctl/default.nix b/pkgs/tools/system/hostctl/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  vendorSha256 = "1lqk3cda0frqp2vwkqa4b3xkdw814wgkbr7g9r2mwxn85fpdcq5c";
> +
> +  buildFlagsArray = [ "-ldflags=-s -w -X github.com/guumaster/hostctl/cmd/hostctl/actions.version=${version}" ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +  postInstall = ''
> +    installShellCompletion --cmd hostctl \

I think a better approach is to rebase this on `staging-next`, do your review/testing/etc now while you're in context (if possible), and merge to `staging-next`.  At least unless some `staging-next` breakage is blocking this or such complications...
