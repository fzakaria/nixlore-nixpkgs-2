From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: minio: allow declarative bucket creation
Date: Fri, 05 Jun 2020 18:32:41 +0000
Message-ID: <89559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89559
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

might be possible with curl as preStart task?

```
  services.minio = {
    enable = true;
    listenAddress = "127.0.0.1:9000";
    accessKey = secrets.S3_ACCESS_KEY_ID;
    secretKey = secrets.S3_SECRET_ACCESS_KEY;
    region = "eu-central-1";
    buckets = [ "test" "backup" "prod" ];
  };
```

### Steps to reproduce

i setup a service with nixos that need a specific s3 bucket. now it has to be done manually, but that is not how it should be on nixos

@bachp @hamishmack

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89559
