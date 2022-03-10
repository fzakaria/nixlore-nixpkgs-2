From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zeyple: init at cc125b7
Date: Thu, 10 Mar 2022 03:19:08 +0000
Message-ID: <163082.rc823298664@nixpkgs.nixlore.dev>
In-Reply-To: <163082.patch.a375b000a673@nixpkgs.nixlore.dev>
References: <163082@nixpkgs.nixlore.dev> <163082.patch.a375b000a673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163082#discussion_r823298664
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/zeyple.nix b/nixos/modules/services/mail/zeyple.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +
> +    users.groups."${cfg.group}" = { };
> +    users.users."${cfg.user}" = {
> +      isSystemUser = true;
> +      group = "${cfg.group}";
> +    };

It is a common pattern in NixOS modules to guard these based on whether or not the user has specified a customer user and group. You might be making too many assumptions otherwise.

```suggestion
    users.groups = optionalAttrs (cfg.group == "zeyple") {
      "${cfg.group}" = { };
    };
    users.users = optionalAttrs (cfg.user == "zeyple") {
      "${cfg.user}" = {
        isSystemUser = true;
        group = cfg.group;
      };
    };
```
