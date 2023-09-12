From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: add declarative profiles
Date: Tue, 12 Sep 2023 22:17:15 +0000
Message-ID: <254647.rc1323660453@nixpkgs.nixlore.dev>
In-Reply-To: <254647.rc1323596920@nixpkgs.nixlore.dev>
References: <254647@nixpkgs.nixlore.dev> <254647.rc1323596920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254647#discussion_r1323660453
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -379,6 +380,52 @@ in {
>            for more details.
>          '';
>        };
> +      ensure-profiles = {
> +        profiles = mkOption {
> +          type = types.attrsOf ini.type;

In my opinion the thing that would make the most sense to check is:
```nix
      connection = {
          id = "realraum";
          type = "wifi";
          interface-name = "wlp3s0";
        };
```
I think checking if connection exits and has the id attribute makes sense, everything else seems like a lot of work for something that's not really specified.

Adding checks for wifi, ipv4, ipv6, gsm, etc just seems overkill. There is also networkamanger plugins that add custom types and and you can just create as many interfaces adhoc as you want so checking interface-name and type also doesn't make too much sense in my opinion
