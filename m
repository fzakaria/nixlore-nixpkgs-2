From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Microsoft Intune
Date: Tue, 25 Apr 2023 06:09:59 +0000
Message-ID: <221628.rc1176045278@nixpkgs.nixlore.dev>
In-Reply-To: <221628@nixpkgs.nixlore.dev>
References: <221628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221628#discussion_r1176045278
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/microsoft-identity-broker/default.nix b/pkgs/tools/security/microsoft-identity-broker/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +  version = "1.4.1";
> +
> +  src = fetchurl {
> +    url = "https://packages.microsoft.com/ubuntu/22.04/prod/pool/main/m/${pname}/${pname}_${version}_amd64.deb";
> +    hash = "sha512-d7eKqB9+OUr/B1ZMwX9T9PfbBn9KpUEmJcCe7LHOoMj1fsETDIjvLmXtzijGwVLhYc1JvjbJXEWoTw0oBb9cFQ==";
> +  };
> +
> +  patches = [ ./execstartpre.patch ];

Please add a comment with an explanation why it is needed.

```suggestion
  patches = [
    # Do not migrate legacy directory in ExecStartPre, it makes …
    ./execstartpre.patch
  ];
```
