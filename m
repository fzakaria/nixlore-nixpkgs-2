From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Wed, 26 May 2021 15:15:40 +0000
Message-ID: <124435.rc639827541@nixpkgs.nixlore.dev>
In-Reply-To: <124435.patch.2aeea08ccb44@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev> <124435.patch.2aeea08ccb44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639827541
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-conduit.nix b/nixos/modules/services/misc/matrix-conduit.nix
> @@ -0,0 +1,168 @@
> [...]
> +          PrivateDevices = true;
> +          PrivateMounts = true;
> +          PrivateUsers = true;
> +          RestrictAddressFamilies = "AF_INET AF_INET6";
> +          RestrictNamespaces = true;
> +          RestrictRealtime = true;
> +          SystemCallArchitectures = "native";
> +          SystemCallFilter = "@system-service";

```suggestion
          SystemCallFilter = [
            "@system-service"
            "~@privileged"
          ];
```

One allow and one deny list is usually a good starting point. And excluding privileged is usually non-breaking as well.
