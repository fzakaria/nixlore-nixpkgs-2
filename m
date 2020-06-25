From: "jktr" <jktr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traefik: unify TOML generation
Date: Thu, 25 Jun 2020 17:03:55 +0000
Message-ID: <89744.c649705199@nixpkgs.nixlore.dev>
In-Reply-To: <89744@nixpkgs.nixlore.dev>
References: <89744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89744#issuecomment-649705199
X-GitHub-Login: jktr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch seems to break my existing traefik configuration. 

The underlying problem is that json doesn't distinguish between integers and floats, but both toml and nix do. So if I specify an integer value in `dynamicConfigOptions`, this is first converted to a json `number` by `builtins.toJSON`. Then, `yj` converts this json `number` to a toml `float`. So the type information is lost when converting to json.

While surprising, this is probably correct behavior on `yj`'s part  (see https://github.com/sclevine/yj/issues/3). Still, this seems to make it impossible to specify traefik settings that expect integers via `dynamicConfigOptions`, as these integer settings are always converted to floats, which will then cause traefik to fail to load the resultant toml with `Cannot start the provider *file.Provider: toml: cannot load TOML value of type float64 into a Go integer`.

For example, lets take a look at the following traefik configuration: 

```
services.traefik = {
  enable = true;
  staticConfigOptions.entryPoints."http"  = { address = ":80";  };
  dynamicConfigOptions = {
    http = {
      middlewares."ratelimit".ratelimit = {
        average = 1;
        burst = 10;
      };
      routers."subdomains" = {
        rule = "HostRegexp(`{subdomain:[a-z]+}.example.com`)";
        service = "nginx";
        middlewares = [ "ratelimit" ];
        priority = 1;
      };
      services."nginx".loadBalancer.servers = [{ url = "h2c://[::1]:8001"; }];
    };
  };
};
```

the above is converted to the following (dynamic) configuration file:

```
[http]
  [http.middlewares]
    [http.middlewares.ratelimit]
      [http.middlewares.ratelimit.ratelimit]
        average = 1.0
        burst = 10.0
  [http.routers]
    [http.routers.subdomains]
      middlewares = ["ratelimit"]
      priority = 1.0
      rule = "HostRegexp(`{subdomain:[a-z]+}.example.com`)"
      service = "nginx"
  [http.services]
    [http.services.nginx]
      [http.services.nginx.loadBalancer]

        [[http.services.nginx.loadBalancer.servers]]
          url = "h2c://[::1]:8001"
```

As you can see, the `average`, `burst` and `priority` settings have their types converted,  causing traefik to fail to load this dynamic configuration.
