From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signald: 0.13.1 -> 0.14.1 and add service
Date: Wed, 13 Oct 2021 01:49:54 +0000
Message-ID: <139472.rc727636310@nixpkgs.nixlore.dev>
In-Reply-To: <139472.rc720813248@nixpkgs.nixlore.dev>
References: <139472@nixpkgs.nixlore.dev> <139472.rc720813248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139472#discussion_r727636310
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/signald.nix b/nixos/modules/services/misc/signald.nix
> @@ -0,0 +1,102 @@
> [...]
> +    enable = mkEnableOption ''
> +      start the signald service with the socket at
> +      /run/signald/signald.sock
> +    '';
> +
> +    user = mkOption {
> +      type = types.str;
> +      default = defaultUser;

If there's a way of setting it up with more minimal sharing then that would be worthwhile. 

As much as I hate to belabour the discussion on this excellent PR, these are quite important considerations from a security perspective given that these services shuttle around people private conversations.

FWIW I have things working using the following (which I didn't consider neat enough to open a PR)

signald:
```nix
{
        DynamicUser = false;
        PrivateTmp = true;
        Group = "signald";
        StateDirectory = "signald";
        UMask = 0027;

      unitConfig = {
        JoinsNamespaceOf = "mautrix-signal.service";
      };
}
```

mautrix-signal
```nix
{
        DynamicUser = true;
        SupplementaryGroups = [ "signald" ];
        BindPaths = "/var/lib/signald";
        UMask = 0023;

      unitConfig = {
        JoinsNamespaceOf = "signald.service";
      };
```
