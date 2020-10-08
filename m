From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: 0.115.6 -> 0.116.2; python3Packages.voluptuous: 0.11.7 -> 0.12.0; pythonPackages.yeelight: 0.5.3 -> 0.5.4
Date: Thu, 08 Oct 2020 06:00:31 +0000
Message-ID: <99986.rc501466367@nixpkgs.nixlore.dev>
In-Reply-To: <99986.patch.5a9a3143fc41@nixpkgs.nixlore.dev>
References: <99986@nixpkgs.nixlore.dev> <99986.patch.5a9a3143fc41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99986#discussion_r501466367
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -88,50 +81,80 @@ in with py.pkgs; buildPythonApplication rec {
> [...]
> +          and not test_create_default_config \
> +          and not test_ensure_config_exists_creates_config \
> +          and not test_ensure_config_exists_uses_existing_config \
> +          and not test_load_yaml_config_converts_empty_files_to_dict \
> +          and not test_load_yaml_config_preserves_key_order \
> +          and not test_load_yaml_config_raises_error_if_malformed_yaml \
> +          and not test_load_yaml_config_raises_error_if_not_dict \
> +          and not test_load_yaml_config_raises_error_if_unsafe_yaml"

using pytestCheckHook would make this look a less intimidating, not to mention you can use comments more effectively
```suggestion
  disabledTests = [
          "test_load_yaml_config_converts_empty_files_to_dict"
          "test_load_yaml_config_preserves_key_order"
          "test_load_yaml_config_raises_error_if_malformed_yaml"
          "test_load_yaml_config_raises_error_if_not_dict"
          "test_load_yaml_config_raises_error_if_unsafe_yaml"
        ];
```
