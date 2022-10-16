From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Sun, 16 Oct 2022 18:02:06 +0000
Message-ID: <191768.rc996474036@nixpkgs.nixlore.dev>
In-Reply-To: <191768.rc996053565@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev> <191768.rc996053565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#discussion_r996474036
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -377,390 +268,945 @@ in {
> [...]
>        ) "Datasource passwords will be stored as plaintext in the Nix store!")
>        (optional (
>          any (x: x.secure_settings != null) cfg.provision.notifiers
>        ) "Notifier secure settings will be stored as plaintext in the Nix store!")
> +      (optional (
> +        builtins.isList cfg.provision.datasources
> +      ) ''
> +          Provisioning Grafana datasources with options had been deprecated.

> Another option would be was deprecated I guess, but it looks like Nixpkgs has an unofficial convention to use has been deprecated.

Not sure, the details regarding which past tenses to use in what case where an arch enemy of mine when learning English :D 

OK, I actually did some research now: strictly speaking, `was deprecated` seems more correct: `has been` is "present perfect continuous" and describes an action that starts in the past and is still going on while `was` is simple past continuous and describes an action that started and ended in the past. Since you already pushed the change, the deprecation happened entirely in the past :upside_down_face: 

(Not going to unresolve this thread since the current wording is consistent, at least :p)
