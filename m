From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datadog-integrations-core: add missing modules and dependencies
Date: Fri, 28 Apr 2023 04:59:35 +0000
Message-ID: <228489.c1526992188@nixpkgs.nixlore.dev>
In-Reply-To: <228489@nixpkgs.nixlore.dev>
References: <228489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228489#issuecomment-1526992188
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The quick and dirty method is to run `agent check nginx`. There'll be a bunch of warnings about missing checks, but none of them should mention `rtloader`, `python`, or `nginx`. It should end with a message saying that no valid checks were found.

The long version is...

### 1. Set up the services

We'll work with nginx as an example, but any of the [v7-supported checks should work](https://github.com/DataDog/integrations-core).

Set up the `nginx` and `datadog-agent` services:

```nix
{
  services.nginx = {
    enable = true;
    statusPage = true;
    virtualHosts = {
      "anything-other-than-localhost" = {
        locations."/" = {
          return = "200 'Hello world'";
        };
      };
    };
  };

  services.datadog-agent = {
    enable = true;
    apiKeyFile = "...";
    # If using a different region, like EU:
    # site = "datadoghq.eu";
    checks = {
      nginx = {
        instances = [
          { nginx_status_url = "http://localhost:80/nginx_status"; }
        ];
      };
    };
  };
}
```

### 2. Run `agent check nginx`

You'll see a bunch of unrelated warnings, but it should eventually print out information about the nginx server.

### 3. Install the nginx integration on https://app.datadoghq.com

Go to the `Integrations` tab on the left, search for nginx, and install.

### 4. Check the dashboard

Go to `Dashboards` and open `NGINX - Metrics`.

Here's a quick test you can run to fill up the dashboard with data:
```bash
nix run stable#wrk -- -t12 -c400 -d1m http://127.0.0.1
```
