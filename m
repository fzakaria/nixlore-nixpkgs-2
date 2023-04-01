From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-loki,promtail: 2.7.4 -> 2.8.0, remove buildGoModule pin, add myself as maintainer
Date: Sat, 01 Apr 2023 12:25:51 +0000
Message-ID: <223757.rc1155104669@nixpkgs.nixlore.dev>
In-Reply-To: <223757.rc1154957960@nixpkgs.nixlore.dev>
References: <223757@nixpkgs.nixlore.dev> <223757.rc1154957960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223757#discussion_r1155104669
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/loki/default.nix b/pkgs/servers/monitoring/loki/default.nix
> @@ -54,7 +54,7 @@ buildGoModule rec {
>      description = "Like Prometheus, but for logs";
>      license = with licenses; [ agpl3Only asl20 ];
>      homepage = "https://grafana.com/oss/loki/";
> -    maintainers = with maintainers; [ willibutz globin mmahut ];
> +    maintainers = with maintainers; [ willibutz globin mmahut indeednotjames ];
>      platforms = platforms.unix;

From what I can tell, `lib.platforms.darwin ++ lib.platforms.linux` != `lib.platforms.unix`.
Can you elaborate?

```bash
# platforms.unix
❯ nix eval --json .#grafana-loki.meta.platforms | jq 'length'
41
# unset
❯ nix eval --json .#grafana-loki.meta.platforms | jq 'length'
22
```
https://github.com/NixOS/nixpkgs/blob/b1581c36189e5063163acb24822ed8a343bf6a8f/pkgs/build-support/go/module.nix#L320
https://github.com/NixOS/nixpkgs/blob/b1581c36189e5063163acb24822ed8a343bf6a8f/pkgs/development/compilers/go/1.20.nix#L180
