From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{consul-template,vault-agent}: init
Date: Sun, 16 Apr 2023 16:13:28 +0000
Message-ID: <216230.rc1167970532@nixpkgs.nixlore.dev>
In-Reply-To: <216230.patch.4e8bde773f76@nixpkgs.nixlore.dev>
References: <216230@nixpkgs.nixlore.dev> <216230.patch.4e8bde773f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216230#discussion_r1167970532
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vault-agent.nix b/nixos/modules/services/security/vault-agent.nix
> @@ -0,0 +1,145 @@
> [...]
> +      wantedBy = ["multi-user.target"];
> +      after = [ "network.target" ];
> +      startLimitIntervalSec = 60;
> +      startLimitBurst = 3;
> +      serviceConfig = {
> +        User = "root";
> +        Group = "root";
> +        ExecStart = "${pkgs.vault}/bin/vault agent -config ${configFile}";

`vault agent` and `consul-template` are incredibly similar to one another.
I think it would be great to somehow support both of them with a single module.

This could be done with just two more module options:
- `package` (`lib.mkPackageOption`) using `lib.getExe` instead of hard-coding `/bin/<binary`
- `type` or whatever, to insert that sub-comment (`vault agent` vs `consul-template`). Could also probably get auto-detected

---

Would also be cool to have a `extraFlags` option, which get passed to `ExecStart` :)
