From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] invidious: unstable-2023-06-06 -> unstable-2023-08-07
Date: Wed, 09 Aug 2023 16:38:00 +0000
Message-ID: <246447.rc1288878382@nixpkgs.nixlore.dev>
In-Reply-To: <246447.rc1285271418@nixpkgs.nixlore.dev>
References: <246447@nixpkgs.nixlore.dev> <246447.rc1285271418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246447#discussion_r1288878382
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/invidious.nix b/nixos/tests/invidious.nix
> @@ -8,6 +8,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>    nodes.machine = { config, lib, pkgs, ... }: {
>      services.invidious = {
>        enable = true;
> +      settings.hmac_key = "required-key";

Oh I wasn't aware of `extraSettingsFile`, I didn't have that in my [original PR](https://github.com/NixOS/nixpkgs/pull/67664), and I don't think it should've been introduced, especially in light of NixOS/rfcs#42.

Instead it would've been best to have a `hmacKeyFile` option of type `nullOr path`, defaulting to `null`, implemented something like this:
```nix
{
  services.invidious.settings.hmac_key = lib.mkIf (cfg.hmacKeyFile != null) (lib.mkDefault "NIXOS_HMAC_KEY_AUTO_REPLACED");

  systemd.services.invidious.preStart =
    if cfg.hmacKeyFile != null then ''
      hmacKey=$(<${lib.escapeShellArg cfg.hmacKeyFile})
      sed "s/NIXOS_HMAC_KEY_AUTO_REPLACED/$hmacKey/" ${configFile} > config/config.yml
    '' else ''
      cp ${configFile} config/config.yml
    '';
}
```
Then for this update making requiring, `hmac_key` required, it could've easily been changed to this:
```nix
{
  services.invidious.settings.hmac_key = lib.mkDefault "NIXOS_HMAC_KEY_AUTO_REPLACED";

  systemd.services.invidious.preStart = ''
    ${if cfg.hmacKeyFile != null then ''
      hmacKeyFile=${lib.escapeShellArg cfg.hmacKeyFile}
    '' else ''
      hmacKeyFile=/var/lib/invidious/hmac_key
      if [[ ! -f "$hmacKeyFile" ]]; then
        # TODO: Ensure restrictive permissions
        pwgen 20 1 > "$hmacKeyFile"
      fi
    ''}
    hmacKey=$(<${lib.escapeShellArg cfg.hmacKeyFile})
    sed "s/NIXOS_HMAC_KEY_AUTO_REPLACED/$hmacKey/" ${configFile} > config/config.yml
  '';
}
```
