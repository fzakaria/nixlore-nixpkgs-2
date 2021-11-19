From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit (Part 1)
Date: Fri, 19 Nov 2021 17:14:20 +0000
Message-ID: <144553.rc753378802@nixpkgs.nixlore.dev>
In-Reply-To: <144553.rc753357461@nixpkgs.nixlore.dev>
References: <144553@nixpkgs.nixlore.dev> <144553.rc753357461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144553#discussion_r753378802
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix-conduit.nix b/nixos/tests/matrix-conduit.nix
> @@ -0,0 +1,98 @@
> [...]
> +      services.nginx = {
> +        enable = true;
> +        virtualHosts.${name} = {
> +          enableACME = false;
> +          forceSSL = false;
> +          enableSSL = false;
> +
> +          locations."/_matrix" = {

According to https://spec.matrix.org/unstable/server-server-api/#resolving-server-names we *should* provide the .well-known path. But as this is a test this is not directly relevant. Also it's only needed for federation. Still we could use this place here to show a good sample configuration e.g. (I hope): Edit: As acme can't be used here maybe instead add this in the documentation somewhere. Or just do it in a second PR.
```nix
{
  services.matrix-conduit = {
    enable = true;
    settings = {
      global = {
        server_name = "example.org";
        allow_encryption = true;
        allow_federation = true;
        #allow_registration = true;
      };
    };
  };

  services.nginx = {
    enable = true;
    recommendedGzipSettings = true;
    recommendedOptimisation = true;
    recommendedProxySettings = true;
    recommendedTlsSettings = true;

    virtualHosts."example.org" = {
      enableACME = true;
      forceSSL = true;

      listen = [
        { ssl = true; port = 443; addr = "0.0.0.0"; }
        { ssl = true; port = 443; addr = "[::0]"; }
        { ssl = true; port = 8448; addr = "0.0.0.0"; }
        { ssl = true; port = 8448; addr = "[::0]"; }
      ];

      extraConfig = ''
        merge_slashes off;
      '';

      locations."= /.well-known/matrix/server".extraConfig = ''
        add_header Content-Type application/json;
        return 200 '${builtins.toJSON { "m.server" = "example.org:8448"; }}';
      '';

      locations."/_matrix" = {
        proxyPass = "http://[::1]:6167$request_uri";
        extraConfig = ''
          proxy_buffering off;
        '';
      };
    };
  };

  networking.firewall.allowedTCPPorts = [ 443 80 8448 ];
}
```
