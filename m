From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/pam: use structured settings for PAM configuration
Date: Sat, 05 Dec 2020 15:31:21 +0000
Message-ID: <105098.rc536809216@nixpkgs.nixlore.dev>
In-Reply-To: <105098.rc532106763@nixpkgs.nixlore.dev>
References: <105098@nixpkgs.nixlore.dev> <105098.rc532106763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105098#discussion_r536809216
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -369,233 +409,272 @@ let
> [...]
> -      value.source = pkgs.writeText "${name}.pam" service.text;
> -    };
> -
> -in
> -
> -{
> +  makePAMService = name: service: let
> +    argumentToString = value: if hasInfix " " value then "[${escape [ "]" ] value}]" else value;

I missed this comment, I was thinking as follows:

```
args = {
  debug = true;
  umask = "0027";
}
```

which would render as `"debug umask=0027"`. The `render` function would check whether the attr value is a string, in which case i renders as `"key=value"` or a boolean, in which case it renders `"key"` if the value is `true`, otherwise `""`. The advantage of this is it allows removing a key, by doing `{ args.debug = mkForce false; }`, I'm not sure theres a nice way of unsetting a key from an attrset?
