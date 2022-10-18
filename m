From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] birdsitelive: init at 0.20.0
Date: Tue, 18 Oct 2022 20:54:48 +0000
Message-ID: <191231.rc998704078@nixpkgs.nixlore.dev>
In-Reply-To: <191231.patch.4b060d7bb940@nixpkgs.nixlore.dev>
References: <191231@nixpkgs.nixlore.dev> <191231.patch.4b060d7bb940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191231#discussion_r998704078
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/birdsitelive.nix b/nixos/modules/services/web-apps/birdsitelive.nix
> @@ -0,0 +1,625 @@
> [...]
> +    name = "bslmanager-config";
> +    runtimeInputs = with pkgs; [ coreutils jq ];
> +    text = ''
> +      cd "$RUNTIME_DIRECTORY"
> +      tmp="$(mktemp ManagerSettings.json.XXXXXXXXXX)"
> +      trap 'rm -f "$tmp"' INT TERM HUP EXIT
> +
> +      ${pkgs.jq}/bin/jq '{

```suggestion
      jq '{
```
if runtimeInputs is working correct we don't need this, right?
