From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: check conf on build
Date: Sat, 16 Jan 2021 19:12:02 +0000
Message-ID: <109250.rc559010107@nixpkgs.nixlore.dev>
In-Reply-To: <109250.patch.922b35c6c1af@nixpkgs.nixlore.dev>
References: <109250@nixpkgs.nixlore.dev> <109250.patch.922b35c6c1af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109250#discussion_r559010107
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/haproxy.nix b/nixos/modules/services/networking/haproxy.nix
> @@ -3,12 +3,15 @@
>  let
>    cfg = config.services.haproxy;
> 
> -  haproxyCfg = pkgs.writeText "haproxy.conf" ''
> +  haproxyCfg = pkgs.runCommand "haproxy.conf" { CONFIG=cfg.config; } ''
> +    cat > $out <<EOF

This needs to be quoted, otherwise parameter expansion and command substitution will be applied in the heredoc, see https://www.gnu.org/software/bash/manual/bash.html#Here-Documents
```suggestion
    cat > $out <<'EOF'
```
