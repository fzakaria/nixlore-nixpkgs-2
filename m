From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/grafana: documentation/warning improvements after #191768
Date: Sat, 19 Nov 2022 19:38:02 +0000
Message-ID: <199150.rc1027133245@nixpkgs.nixlore.dev>
In-Reply-To: <199150.patch.98cadbcf7004@nixpkgs.nixlore.dev>
References: <199150@nixpkgs.nixlore.dev> <199150.patch.98cadbcf7004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199150#discussion_r1027133245
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -330,19 +351,7 @@ in {
> [...]
> -                  ln -sf ''${rulesFile} $out/alerting/rules.yaml
> -                  ln -sf ''${contactPointsFile} $out/alerting/contactPoints.yaml
> -                  ln -sf ''${policiesFile} $out/alerting/policies.yaml
> -                  ln -sf ''${templatesFile} $out/alerting/templates.yaml
> -                  ln -sf ''${muteTimingsFile} $out/alerting/muteTimings.yaml
> -                  \'\'
> -              '';
> +              defaultText = "directory with all provisioning files linked together";

```suggestion
              defaultText = "directory with links to files generated from config.grafana.provision";
```
(ideally with the option linking syntax, don't know what that is nowadays)
