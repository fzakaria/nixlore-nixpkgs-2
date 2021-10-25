From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Mon, 25 Oct 2021 14:56:05 +0000
Message-ID: <119110.c951012718@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-951012718
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The minimum should be
```nix
{
  services.peertube = {
    enable = true;
    localDomain = "peertube.localhost";
    serviceEnvironmentFile = "/etc/nixos/secrets/peertube-root"; # don't do this
    database = {
      createLocally = true;
    };
    redis = {
      createLocally = true;
    };
  };
  networking.extraHosts =
    ''
      127.0.0.1 peertube.localhost
  '';
}
```
(at least it works for me
