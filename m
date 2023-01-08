From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youki: init at 0.0.4
Date: Sun, 08 Jan 2023 15:54:29 +0000
Message-ID: <209617.rc1064165037@nixpkgs.nixlore.dev>
In-Reply-To: <209617.patch.9245a1823677@nixpkgs.nixlore.dev>
References: <209617@nixpkgs.nixlore.dev> <209617.patch.9245a1823677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209617#discussion_r1064165037
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/youki/default.nix b/pkgs/applications/virtualization/youki/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    owner = "containers";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-XwapCfu6Me0xSe+qFz9BFRYpQvG+ztb6QyhGejYRPb4=";
> +  };
> +
> +  buildInputs = [ dbus libseccomp systemd ];
> +  nativeBuildInputs = [ pkg-config installShellFiles ];

doesn't really matter but usually `nativeBuildInputs` comes before `buildInputs`
```suggestion
  nativeBuildInputs = [ pkg-config installShellFiles ];

  buildInputs = [ dbus libseccomp systemd ];
```
