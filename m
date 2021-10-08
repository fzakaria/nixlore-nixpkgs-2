From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-policy-agent: 0.32.1 -> 0.33.1
Date: Fri, 08 Oct 2021 11:59:39 +0000
Message-ID: <140769.rc724948708@nixpkgs.nixlore.dev>
In-Reply-To: <140769.patch.cd8b4d3ba988@nixpkgs.nixlore.dev>
References: <140769@nixpkgs.nixlore.dev> <140769.patch.cd8b4d3ba988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140769#discussion_r724948708
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/open-policy-agent/default.nix b/pkgs/development/tools/open-policy-agent/default.nix
> @@ -1,26 +1,69 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +
>    subPackages = [ "." ];
>  
>    ldflags = [ "-s" "-w" "-X github.com/open-policy-agent/opa/version.Version=${version}" ];
>  
> +  tags = [ ]
> +    ++ lib.optional enableWasmEval (

```suggestion
  tags = lib.optional enableWasmEval (
```
