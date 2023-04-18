From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] base16384: init at 2.2.2
Date: Tue, 18 Apr 2023 02:19:54 +0000
Message-ID: <221060.rc1169421457@nixpkgs.nixlore.dev>
In-Reply-To: <221060@nixpkgs.nixlore.dev>
References: <221060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221060#discussion_r1169421457
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/base16384/default.nix b/pkgs/tools/text/base16384/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "fumiama";
> +    repo = pname;
> +    rev = "refs/tags/v${version}";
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
