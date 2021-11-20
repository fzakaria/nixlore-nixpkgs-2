From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p2pool: init at 1.4
Date: Sat, 20 Nov 2021 17:59:16 +0000
Message-ID: <146623.rc753698478@nixpkgs.nixlore.dev>
In-Reply-To: <146623@nixpkgs.nixlore.dev>
References: <146623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146623#discussion_r753698478
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/p2pool.nix b/nixos/modules/services/misc/p2pool.nix
> @@ -0,0 +1,181 @@
> [...]
> +        ++ (filter (x: x != "") [
> +          (optionalString cfg.lightMode "--light-mode")
> +          (optionalString cfg.noCache "--no-cache")
> +          (optionalString cfg.noColor "--no-color")
> +        ])
> +      )
> +    }
> +  '';

Try something like this:
```suggestion
  arguments = escapeShellArgs
    (["--zmq-port" cfg.zmqPort
      "--rpc-port" cfg.rpcPort
      "--host" cfg.host
      "--wallet" cfg.wallet
      "--loglevel" cfg.logLevel
     ] ++ (lists.optionals (isListNotEmpty cfg.stratumServers) ["--stratum" (addressesToStringSep cfg.stratumServers)])
       ++ (lists.optionals (isListNotEmpty cfg.p2pServers) ["--p2p" (addressesToStringSep cfg.p2pServers)])
       ++ (lists.optionals (isListNotEmpty cfg.p2poolNodes) ["--addpeers" (addressesToStringSep cfg.p2poolNodes)])
       ++ (optional cfg.lightMode "--light-mode")
       ++ (optional cfg.noCache "--no-cache")
       ++ (optional cfg.noColor "--no-color"));
```

and do `ExecStart = ${pkgs.p2pool}/bin/p2pool ${arguments}`.
