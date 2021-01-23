From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/nomad: add extraSettingsPaths option to nomad service
Date: Sat, 23 Jan 2021 17:51:13 +0000
Message-ID: <109761.rc563179825@nixpkgs.nixlore.dev>
In-Reply-To: <109761.patch.0c52d114d9e9@nixpkgs.nixlore.dev>
References: <109761@nixpkgs.nixlore.dev> <109761.patch.0c52d114d9e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109761#discussion_r563179825
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nomad.nix b/nixos/tests/nomad.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +            server = {
> +              enabled = true;
> +              bootstrap_expect = 1;
> +            };
> +          };
> +
> +          extraSettingsPaths = [ config.environment.etc."nomad.custom.json".source ];

```suggestion
          extraSettingsPaths = [ "/etc/nomad.custom.json" ];
```

Otherwise it's the store path, making the `environment.etc` part above unnecessary.

The alternative is to inline it, but it's a good idea to test with a non-store path.
