From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darklua: init at 0.9.0
Date: Sun, 21 May 2023 01:14:30 +0000
Message-ID: <233119.rc1199679478@nixpkgs.nixlore.dev>
In-Reply-To: <233119.patch.0305e8da5b42@nixpkgs.nixlore.dev>
References: <233119@nixpkgs.nixlore.dev> <233119.patch.0305e8da5b42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233119#discussion_r1199679478
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/darklua/default.nix b/pkgs/development/tools/darklua/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "seaofvoices";
> +    repo = "darklua";
> +    rev = "v${version}";
> +    hash = "sha256-ABzhtAbWv2oM4VqxRUWC+xh2fwUw1s2iU1IWb5EEhiE=";
> +  };
> +
> +  cargoHash = "sha256-36YN/7aI69xsnwGz8oQG5RZu8XjQ9vwQtRNMWQ7pT0Q=";
> +

this makes it work on aarch64-linux

```suggestion

  # error: linker `aarch64-linux-gnu-gcc` not found
  postPatch = ''
    rm .cargo/config.toml
  '';

```
