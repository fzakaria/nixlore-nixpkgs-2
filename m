From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: init at 0.65.2
Date: Thu, 19 Jan 2023 10:32:53 +0000
Message-ID: <161805.c1396756546@nixpkgs.nixlore.dev>
In-Reply-To: <161805@nixpkgs.nixlore.dev>
References: <161805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161805#issuecomment-1396756546
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, in case I want to try out Outline with local storage and authentication, what is the correct way to get it working?

```
  services.outline = {
    enable = true;
    publicUrl = "http://localhost";

    storage = {
      accessKey = "outline";
      secretKeyFile = "/var/lib/outline/storage_secret";
      uploadBucketUrl = "http://storage.localhost";
      uploadBucketName = "outline";
    };

  };

  services.minio = {
    enable = true;
    listenAddress = "127.0.0.1:9000";
    consoleAddress = "127.0.0.1:9001";
    rootCredentialsFile = "/path/to/secrets/minio-credentials";
  };

  services.nginx.virtualHosts = {
    "storage.localhost" = {
      forceSSL = true;
      enableACME = true;
      locations."/" = {
        proxyPass = "http://${config.services.minio.listenAddress}";
      };
    };
    
    "console.storage.localhost" = {
      forceSSL = true;
      enableACME = true;
      locations."/" = {
        proxyPass = "http://${config.services.minio.consoleAddress}";
      };
    };
  };
```

Do I need to configure minio any further? How to manage the authentication?
