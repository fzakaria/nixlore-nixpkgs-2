From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: init at 0.65.2
Date: Thu, 16 Jun 2022 10:11:22 +0000
Message-ID: <161805.c1157483824@nixpkgs.nixlore.dev>
In-Reply-To: <161805@nixpkgs.nixlore.dev>
References: <161805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161805#issuecomment-1157483824
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, feel free to try now. If you need inspiration, this configuration is probably a good start:

```nix
{
  services.outline = {
    enable = true;
    package = pkgs.outline.overrideAttrs (oldAttrs: {
      patchPhase = ''
        sed -i "117d;119,123d" server/env.ts
      '';
    });
    publicUrl = "https://wiki.example.com";

    storage = {
      accessKey = "outline";
      secretKeyFile = "/var/lib/outline/storage_secret";
      uploadBucketUrl = "https://storage.example.com";
      uploadBucketName = "outline";
    };

   # And one of the authentication options here.
  };
}
```

At the moment, you'll still need to patch the package as done so above. This will no longer be necessary once Outline releases a new version.
