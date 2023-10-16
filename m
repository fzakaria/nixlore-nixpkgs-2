From: "jfroche" <jfroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tang: create module for tang server
Date: Mon, 16 Oct 2023 10:46:49 +0000
Message-ID: <247037.rc1360473059@nixpkgs.nixlore.dev>
In-Reply-To: <247037.rc1359837387@nixpkgs.nixlore.dev>
References: <247037@nixpkgs.nixlore.dev> <247037.rc1359837387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247037#discussion_r1360473059
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tang.nix b/nixos/modules/services/security/tang.nix
> @@ -0,0 +1,97 @@
> [...]
> +      description = "Tang server";
> +      path = [ cfg.package ];
> +      serviceConfig = {
> +        StandardInput = "socket";
> +        StandardOutput = "socket";
> +        StandardError = "journal";
> +        User = "tang";
> +        Group = "tang";

Not really. I was thinking that maybe we should give to another user/group the permission to rotate the keys but we would have to create the static user/group.
