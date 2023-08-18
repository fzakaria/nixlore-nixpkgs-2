From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/influxdb2: add provisioning and nixos tests
Date: Fri, 18 Aug 2023 01:08:39 +0000
Message-ID: <249502.r1583687437@nixpkgs.nixlore.dev>
In-Reply-To: <249502@nixpkgs.nixlore.dev>
References: <249502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249502#pullrequestreview-1583687437
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I thinks that a better API might look like:
```nix
provisioning.resources = {
  organization = {
    acme-corp = {
      present = true; # the default
      some-attribute = "bar";
      bucket = {
        example = {
          present = false; # indicates removal
        };
      };
    };
  };
}
```
