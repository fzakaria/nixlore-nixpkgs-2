From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-mimir: fix package name in module
Date: Tue, 07 Jun 2022 12:29:51 +0000
Message-ID: <176635.rc891157363@nixpkgs.nixlore.dev>
In-Reply-To: <176635.rc890865129@nixpkgs.nixlore.dev>
References: <176635@nixpkgs.nixlore.dev> <176635.rc890865129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176635#discussion_r891157363
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/mimir.nix b/nixos/modules/services/monitoring/mimir.nix
> @@ -29,7 +29,7 @@ in {
>  
>    config = mkIf cfg.enable {
>      # for mimirtool
> -    environment.systemPackages = [ pkgs.mimir ];
> +    environment.systemPackages = [ pkgs.grafana-mimir ];

Yes, I think that having the package with name (pname) and a different alias (top-level) only cause confusion.

Now, nitpick moment (sorry), `grafana-mimir` sounds better to me because of other Grafana projects that we have (`grafana`, `grafana-loki`, `grafana-agent`).
