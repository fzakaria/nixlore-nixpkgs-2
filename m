From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nncp: 7.7.0 -> 8.0.2, add NixOS module
Date: Tue, 30 Nov 2021 12:50:27 +0000
Message-ID: <146011.rc759246143@nixpkgs.nixlore.dev>
In-Reply-To: <146011.patch.8d45e389e1da@nixpkgs.nixlore.dev>
References: <146011@nixpkgs.nixlore.dev> <146011.patch.8d45e389e1da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146011#discussion_r759246143
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nncp.nix b/nixos/modules/services/networking/nncp.nix
> @@ -0,0 +1,151 @@
> [...]
> +
> +      group = mkOption {
> +        type = types.str;
> +        default = "nncp";
> +        description = ''
> +          UNIX group that users must be in to use <literal>nncp</literal>.
> +        '';
> +      };

Does this option make the module easier to use for the user or make the module more complicated to understand/maintain?

I would suggest that maybe just using `nncp` as a hard coded group might be better. If I'm incorrect (I don't know anything about `nncp`, so very possible!) then we should consider following the common pattern in NixOS and only provision the group if the sysadmin leaves the default value of `nncp`:

```nix
users.groups = optionalAttrs (programCfg.group == "nncp") {
  nncp = { };
}
```
