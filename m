From: "antoinerg" <antoinerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: minio: access key is not properly set
Date: Thu, 20 May 2021 02:34:58 +0000
Message-ID: <123759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123759
X-GitHub-Login: antoinerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The minio service set environment variables
- `MINIO_ACCESS_KEY`
- `MINIO_SECRET_KEY`

which are [both deprecated since RELEASE.2021-04-22T15-44-28Z](https://docs.min.io/minio/baremetal/reference/minio-server/minio-server.html#envvar.MINIO_ACCESS_KEY). This is the release currently used hence the breakage.

Tested on [nixos-20.09.4125.7974217f94c](https://releases.nixos.org/?prefix=nixos/20.09/nixos-20.09.4125.7974217f94c/)

**To Reproduce**
```nix
  services.minio = {
    enable = true;
    listenAddress = ":9000";
    accessKey = "admin";
    secretKey = "123456789";
  };
```

**Expected behavior**
It should be possible to login with the provided key.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123759
