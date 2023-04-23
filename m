From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Kafka: Settings and KRaft support
Date: Sun, 23 Apr 2023 14:03:54 +0000
Message-ID: <224611.rc1174587434@nixpkgs.nixlore.dev>
In-Reply-To: <224611.patch.cfe3ca1f2f2c@nixpkgs.nixlore.dev>
References: <224611@nixpkgs.nixlore.dev> <224611.patch.cfe3ca1f2f2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224611#discussion_r1174587434
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/apache-kafka.nix b/nixos/modules/services/misc/apache-kafka.nix
> @@ -112,27 +164,49 @@ in {
> [...]
>  
> -  config = mkIf cfg.enable {
> -
> -    environment.systemPackages = [cfg.package];
> +  imports = [
> +    (mkRenamedOptionModule
> +      [ "services" "apache-kafka" "brokerId" ]
> +      [ "services" "apache-kafka" "settings" ''"broker.id"'' ])

This escaping shouldn't be necessary.

```suggestion
      [ "services" "apache-kafka" "settings" "broker.id" ])
```

If anything tries to parse that `.` or renders this as an option path without escaping, that's its mistake, not a mistake here.
