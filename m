From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow arbitrary parameters in upstream servers
Date: Sat, 06 May 2023 22:08:45 +0000
Message-ID: <224688.rc1186751988@nixpkgs.nixlore.dev>
In-Reply-To: <224688.rc1186719985@nixpkgs.nixlore.dev>
References: <224688@nixpkgs.nixlore.dev> <224688.rc1186719985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224688#discussion_r1186751988
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -923,13 +923,11 @@ in
> [...]
>                  options = {
> -                  backup = mkOption {
> -                    type = types.bool;
> -                    default = false;
> -                    description = lib.mdDoc ''
> -                      Marks the server as a backup server. It will be passed
> -                      requests when the primary servers are unavailable.
> -                    '';

Sorry, I wasn't clear: I'm suggesting that we get rid of `extraOptions` and instead use the submodule itself to set `server` parameters, using a function like this one:

```nix
let toParameter = key: value:
  if builtins.isBool value
  then lib.optionalString value key
  else "${key}=${toString value}";
```

Then use it to render the `server` directive as follows:

```nix
''
  server ${name} ${concatStringsSep " " (mapAttrsToList toParameter server)};
''
```

The examples would then look something like this:

```nix
{
  servers."backend1.example.com:8080" = { weight = 5; };
  servers."backend2.example.com" = { max_fails = 3; fail_timeout = "30s"; };
  servers."backend3.example.com" = {};
}
```
