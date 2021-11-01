From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] smokeping service improvements
Date: Mon, 01 Nov 2021 16:34:54 +0000
Message-ID: <144127.rc740355955@nixpkgs.nixlore.dev>
In-Reply-To: <144127.rc740322019@nixpkgs.nixlore.dev>
References: <144127@nixpkgs.nixlore.dev> <144127.rc740322019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144127#discussion_r740355955
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/smokeping.nix b/nixos/modules/services/networking/smokeping.nix
> @@ -311,15 +328,23 @@ in
> [...]
>        requires = [ "smokeping.service"];
> -      partOf = [ "smokeping.service"];
>        path = with pkgs; [ bash rrdtool smokeping thttpd ];
> -      script = ''thttpd -u ${cfg.user} -c "**.fcgi" -d ${smokepingHome} -p ${builtins.toString cfg.port} -D -nos'';
> -      serviceConfig.Restart = "always";
> +      serviceConfig = {
> +        Restart = "always";
> +        ExecStart = lib.concatStringsSep " " (lib.concatLists [

It allows to do things like I did below,

```
(lib.optional (cfg.host != null) "-h ${cfg.host}")
```

which itself is a list (either `[]` or one with contents) without having to use `++`, which is not `diff` / merge conflict avoidance friendly:

In the below you can delete any line (including the first or last) and have it be a single-line diff.

The closest to it without `concat` is

```
      (
        [
          "${pkgs.thttpd}/bin/thttpd"
          "-u ${cfg.user}"
          ''-c "**.fcgi"''
          "-d ${smokepingHome}"
        ]
        ++ (lib.optional (cfg.host != null) "-h ${cfg.host}")
        ++ [
          "-p ${builtins.toString cfg.port}"
          "-D -nos"
        ]
      )
```

which doesn't allow deleting the first `[]` block without also having to touch the `++` on the next line, because `++` is a binary operator and list elements aren't. `++`-based syntax tends to introduce merge conflicts in nixpkgs.

So it's a tradeoff between slight structural wrapping, and slightly improved merge conflict avoidance.

I don't' have a big preference either way.
