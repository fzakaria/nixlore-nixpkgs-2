From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: init at 0.65.2
Date: Sun, 17 Jul 2022 17:53:48 +0000
Message-ID: <161805.c1186580299@nixpkgs.nixlore.dev>
In-Reply-To: <161805@nixpkgs.nixlore.dev>
References: <161805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161805#issuecomment-1186580299
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh sorry, forgot to update the Yarn lockfile after the last version bump. Compiling should work again.

> Currently trying to test and setup your outline package and module, looks already great :) Would it be possible to use minio as backend provider as default and setup it automatically? The first setup to just test outline would be much easier then. But of course this is just an optional feature :)

I had already thought about that, but the problem is that it would probably require some refactoring of the Minio module to work, because it doesn't yet allow to decoratively create buckets and tokens. We *could* hack something together that uses the Minio API to create a bucket for us, but I'm not entirely sure if that's worth it…

In case it helps, this is the Minio config I am currently using:

```nix
{
  services.minio = {
    enable = true;
    listenAddress = "127.0.0.1:9000";
    consoleAddress = "127.0.0.1:9001";
    rootCredentialsFile = "/path/to/secrets/minio-credentials";
  };
  
  services.nginx.virtualHosts = {
    "storage.example.com" = {
      forceSSL = true;
      enableACME = true;
      locations."/" = {
        proxyPass = "http://${config.services.minio.listenAddress}";
      };
    };
    
    "console.storage.example.com" = {
      forceSSL = true;
      enableACME = true;
      locations."/" = {
        proxyPass = "http://${config.services.minio.consoleAddress}";
      };
    };
  };

  services.outline = {
    # ...
    storage = {
      accessKey = "outline";
      secretKeyFile = "/path/to/secrets/outline-storage-key";
      uploadBucketUrl = "https://storage.example.com";
      uploadBucketName = "outline";
    };
  };
}
```

The bucket itself is created directly through Minio's web interface.
