From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] base16384: init at 2.2.2
Date: Mon, 08 May 2023 17:00:42 +0000
Message-ID: <230703.rc1187673908@nixpkgs.nixlore.dev>
In-Reply-To: <230703.patch.d2e06ffe205c@nixpkgs.nixlore.dev>
References: <230703@nixpkgs.nixlore.dev> <230703.patch.d2e06ffe205c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230703#discussion_r1187673908
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/base16384/default.nix b/pkgs/tools/text/base16384/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "fumiama";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-5Dfu88aAVtpNAwHAo+LOxe+jpgDhNdHYkWex42dCK0s=";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];

```suggestion
  nativeBuildInputs = [ cmake installShellFiles ];

  postInstall = ''
    installManPage base16384.1
  '';
```
