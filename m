From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] game-devices-udev-rules: init at 0.21
Date: Thu, 29 Jun 2023 04:31:05 +0000
Message-ID: <239974.rc1246087215@nixpkgs.nixlore.dev>
In-Reply-To: <239974.patch.33d5a0fa90fb@nixpkgs.nixlore.dev>
References: <239974@nixpkgs.nixlore.dev> <239974.patch.33d5a0fa90fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239974#discussion_r1246087215
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/game-devices-udev-rules/default.nix b/pkgs/os-specific/linux/game-devices-udev-rules/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    install -D 71-personal_communication_systems_inc-controllers.rules $out/lib/udev/rules.d/71-personal_communication_systems_inc-controllers.rules
> +    install -D 71-powera-controllers.rules $out/lib/udev/rules.d/71-powera-controllers.rules
> +    install -D 71-razer-controllers.rules $out/lib/udev/rules.d/71-razer-controllers.rules
> +    install -D 71-sony-controllers.rules $out/lib/udev/rules.d/71-sony-controllers.rules
> +    install -D 71-sony-vr.rules $out/lib/udev/rules.d/71-sony-vr.rules
> +    install -D 71-valve-controllers.rules $out/lib/udev/rules.d/71-valve-controllers.rules
> +    install -D 71-valve-vr.rules $out/lib/udev/rules.d/71-valve-vr.rules
> +    install -D 71-zeroplus_technology_corporation-controllers.rules $out/lib/udev/rules.d/71-zeroplus_technology_corporation-controllers.rules

```suggestion
  install -Dm444 -t "$out/lib/udev/rules.d" *.rules
```
