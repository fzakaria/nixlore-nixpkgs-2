From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] air: init at 1.15.1
Date: Wed, 24 Feb 2021 07:56:39 +0000
Message-ID: <114201.rc581722459@nixpkgs.nixlore.dev>
In-Reply-To: <114201.patch.c411077ef6cf@nixpkgs.nixlore.dev>
References: <114201@nixpkgs.nixlore.dev> <114201.patch.c411077ef6cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114201#discussion_r581722459
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/air/default.nix b/pkgs/development/tools/air/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  vendorSha256 = "0k28rxnd0vyb6ljbi83bm1gl7j4r660a3ckjxnzc2qzwvfj69g53";
> +
> +  subPackages = [ "." ];
> +
> +  meta = with lib; {
> +    description = "Live reload for Go apps";
> +    homepage = "https://github.com/cosmtrek/air";
> +    license = licenses.gpl3;

Upstream doesn't mention that they support "any later" GPLv3 licenses. 

```suggestion
    license = licenses.gpl3Only;
```

Just to be sure https://github.com/cosmtrek/air/issues/142
