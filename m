From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostctl: init at 1.0.14
Date: Tue, 27 Oct 2020 00:44:58 +0000
Message-ID: <100048.rc512350902@nixpkgs.nixlore.dev>
In-Reply-To: <100048.patch.b016ae02e6f5@nixpkgs.nixlore.dev>
References: <100048@nixpkgs.nixlore.dev> <100048.patch.b016ae02e6f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100048#discussion_r512350902
X-GitHub-Login: zowoq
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

This style still isn't able to be used yet as it's in `staging-next`.

It was briefly on master due to a bad merge that included commits from `staging`/`staging-next`.
