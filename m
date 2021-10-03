From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy-ui: add static assets
Date: Sun, 03 Oct 2021 07:47:38 +0000
Message-ID: <140345.c932882644@nixpkgs.nixlore.dev>
In-Reply-To: <140345@nixpkgs.nixlore.dev>
References: <140345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140345#issuecomment-932882644
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the executable is hidden. The way to test is to run
`${nodejs}/bin/node ${unwrapped}/libexec/lemmy-ui/node_modules/lemmy-ui/dist/js/server.js` from a systemd service.
it also needs a reverse proxy to expose the files assets.

This is actually for this PR https://github.com/NixOS/nixpkgs/pull/139174
upon testing that PR we found out that the assets directory was needed.
Perhaps we should keep it as part of that PR ?
to test that PR, you have to do something like

```
  services.lemmy = {
    enable = false;
    useLocalPostgres = true;
    initialisePostgres = true;
    settings.hostname = "https://lemmy.union.rocks";
    jwtSecretPath = "/run/secrets/lemmyJwt";
  };
  
  services.caddy.virtualHosts."lemmy.union.rocks" = {
    extraConfig = ''
      reverse_proxy 127.0.0.1:1234
    '';
  };
```
upon enabling that service the domain name will fail with missing assets.
