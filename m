From: "h3ndrik" <h3ndrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kasmweb: 1.12.0 -> 1.15.0
Date: Wed, 21 Feb 2024 13:00:54 +0000
Message-ID: <246777.r1893129596@nixpkgs.nixlore.dev>
In-Reply-To: <246777@nixpkgs.nixlore.dev>
References: <246777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246777#pullrequestreview-1893129596
X-GitHub-Login: h3ndrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I hope this gets merged soon. I have an additional comment / question:

Is it possible to run this with podman's docker compatibility mode?

```nix
  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
    dockerSocket.enable = true;
    defaultNetwork.settings.dns_enabled = true;
  };
  virtualisation.oci-containers.backend = lib.mkForce "podman";
```
