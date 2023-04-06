From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meraki-cli: init at 1.5.0
Date: Thu, 06 Apr 2023 18:51:32 +0000
Message-ID: <222266.rc1160146473@nixpkgs.nixlore.dev>
In-Reply-To: <222266.patch.2bac5de0f91d@nixpkgs.nixlore.dev>
References: <222266@nixpkgs.nixlore.dev> <222266.patch.2bac5de0f91d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222266#discussion_r1160146473
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/meraki-cli/default.nix b/pkgs/tools/admin/meraki-cli/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    jinja2
> +    meraki
> +    rich
> +  ];
> +
> +  nativeBuildInputs = [
> +    pytestCheckHook
> +    requests-mock

Is `requests-mock` possibly a `nativeCheckInput` rather than a `nativeBuildInput`? Things in `nativeCheckInput` are native deps only needed for tests (and don't get pulled in when `doCheck = false`)
