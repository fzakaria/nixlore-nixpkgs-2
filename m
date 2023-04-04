From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.wakatime-fish: init at 0.0.3
Date: Tue, 04 Apr 2023 08:42:35 +0000
Message-ID: <224606.rc1156925403@nixpkgs.nixlore.dev>
In-Reply-To: <224606.patch.32f10b45f845@nixpkgs.nixlore.dev>
References: <224606@nixpkgs.nixlore.dev> <224606.patch.32f10b45f845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224606#discussion_r1156925403
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/wakatime-fish.nix b/pkgs/shells/fish/plugins/wakatime-fish.nix
> @@ -0,0 +1,30 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace conf.d/wakatime.fish \
> +      --replace "if type -p wakatime" "if type -p ${lib.getExe wakatime}" \
> +      --replace "(type -p wakatime)" "${lib.getExe wakatime}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "fish plugin for wakatime";

```suggestion
    description = "A fish plugin for wakatime";
```
