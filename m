From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lxc-container: split logic into a profile and installation image module
Date: Sat, 27 Aug 2022 01:06:51 +0000
Message-ID: <164129.rc956515971@nixpkgs.nixlore.dev>
In-Reply-To: <164129.rc950182108@nixpkgs.nixlore.dev>
References: <164129@nixpkgs.nixlore.dev> <164129.rc950182108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164129#discussion_r956515971
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/lxc-container.nix b/nixos/modules/profiles/lxc-container.nix
> @@ -0,0 +1,47 @@
> [...]
> +      }
> +    ];
> +
> +    extraCommands = "mkdir -p proc sys dev";
> +  };
> +
> +  # Add the overrides from lxd distrobuilder
> +  systemd.extraConfig = ''

This block actually isn't serving its purpose. It was already incorrect, but updating it isn't making a difference.

```
Aug 27 00:33:34 wire1 systemd[1]: /etc/systemd/system.conf:14: Unknown section 'Service'. Ignoring.
```

These need to be service configs, added to the services. Distrobuilder either adds it to `/etc/systemd/system/service.d/lxc.conf` or every .service file in systemd's path. https://github.com/lxc/distrobuilder/blob/f15eec09df7b04f1bede66b0f31354da66748c9a/distrobuilder/main.go#L713-L718

I don't see a way to add it to `service.d` currently, but am happy to be corrected. The original author actually [asked about creating this global service override](https://github.com/NixOS/nixpkgs/pull/120965#issuecomment-828113362), but it ended up here incorrectly.
