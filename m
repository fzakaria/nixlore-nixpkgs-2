From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logstash: Add logstashJvmOptionsFile option
Date: Mon, 01 Nov 2021 21:42:04 +0000
Message-ID: <144123.rc740549290@nixpkgs.nixlore.dev>
In-Reply-To: <144123.rc740494430@nixpkgs.nixlore.dev>
References: <144123@nixpkgs.nixlore.dev> <144123.rc740494430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144123#discussion_r740549290
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logstash.nix b/nixos/modules/services/logging/logstash.nix
> @@ -23,12 +23,16 @@ let
>  
>    logstashSettingsYml = pkgs.writeText "logstash.yml" cfg.extraSettings;
>  
> +  logstashJvmOptionsFile = pkgs.writeText "jvm.options" cfg.extraJvmOptions;
> +
>    logstashSettingsDir = pkgs.runCommand "logstash-settings" {
> +      inherit logstashJvmOptionsFile;
>        inherit logstashSettingsYml;

I had this originally but then split it up because not-merging independent things into single lines with arbitrary line breaks makes for less merge conflicts / easier cherry-pickability.
