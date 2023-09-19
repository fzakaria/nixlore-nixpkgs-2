From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/immich: init at 1.79.1
Date: Tue, 19 Sep 2023 05:18:55 +0000
Message-ID: <244803.c1724845150@nixpkgs.nixlore.dev>
In-Reply-To: <244803@nixpkgs.nixlore.dev>
References: <244803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244803#issuecomment-1724845150
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> failed to build on unstable because of python insight broken package

Should be solved by using
```nix
python = python3.override {
  packageOverrides = self: super: {
    protobuf = super.protobuf.override {
      inherit (pkgs.onnxruntime) protobuf;
    };
  };
};
```
