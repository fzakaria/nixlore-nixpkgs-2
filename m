From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-copy-id: init at 8.4p1
Date: Sun, 31 Jan 2021 17:36:42 +0000
Message-ID: <105896.rc567458521@nixpkgs.nixlore.dev>
In-Reply-To: <105896@nixpkgs.nixlore.dev>
References: <105896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105896#discussion_r567458521
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -18,124 +19,148 @@
> [...]
> +    meta = withDescription "An implementation of the SSH protocol";
> +  };
> +
> +  ssh-copy-id = stdenv.mkDerivation {
> +    pname = "ssh-copy-id";
> +    inherit src version;
> +
> +    phases = [ "unpackPhase" "patchPhase" "installPhase" "fixupPhase" ];

```suggestion
```

Please disable phases which should not run with ``dont... = true;``
