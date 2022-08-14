From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: init at 0.65.2
Date: Sun, 14 Aug 2022 11:04:20 +0000
Message-ID: <161805.c1214339534@nixpkgs.nixlore.dev>
In-Reply-To: <161805@nixpkgs.nixlore.dev>
References: <161805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161805#issuecomment-1214339534
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, doesn’t seem to work with 
```
  services.minio = {
    enable = true;
    listenAddress = "127.0.0.1:9000";
    consoleAddress = "127.0.0.1:9001";
    rootCredentialsFile = "/secrets/minio_creds";
    accessKey = "outline";
  };

  services.outline = {
    enable = true;
    concurrency = 6;
    port = 12000;
    storage = {
      accessKey = "outline";
      secretKeyFile = "/secrets/outline-keys";
      uploadBucketUrl = "127.0.0.1:9000";
      uploadBucketName = "outline";
    };
  };

```

Service spawns, but 12000 is not open :/

No errors in the log
