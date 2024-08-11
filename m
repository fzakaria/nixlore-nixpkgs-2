From: "bmwagner18" <bmwagner18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: recommended-proxy-headers.conf is included both globally and when using proxy_pass
Date: Sun, 11 Aug 2024 02:40:34 +0000
Message-ID: <156956.c2282360607@nixpkgs.nixlore.dev>
In-Reply-To: <156956@nixpkgs.nixlore.dev>
References: <156956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156956#issuecomment-2282360607
X-GitHub-Login: bmwagner18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case someone else stumbles into this issue when diagnosing a similar problem, or if we want to add it to the documentation, this is the required config to undo the recommendedProxySettings as per the [nginx documentation](https://web.archive.org/web/20240805072415/https://nginx.org/en/docs/http/ngx_http_proxy_module.html#proxy_set_header).

```
services = {
    nginx = {
      recommendedProxySettings = true;
      recommendedTlsSettings = true;
      recommendedOptimisation = true;
      recommendedGzipSettings = true;
      virtualHosts = {
        "transmission.example.com" = {
          locations."/" = {
            proxyPass = "http://127.0.0.1:9091";
            # Undo the "recommendedProxySettings"
            extraConfig = ''
                    proxy_set_header Host $proxy_host;
                    proxy_set_header Connection close;
                    proxy_set_header X-Real-IP "";
                    proxy_set_header X-Forwarded-For "";
                    proxy_set_header X-Forwarded-Proto "";
                    proxy_set_header X-Forwarded-Host "";
                    proxy_set_header X-Forwarded-Server "";
            '';
          };
          forceSSL = true;
          enableACME = true;
          # Use DNS Challenge.
          acmeRoot = null;
};
```
