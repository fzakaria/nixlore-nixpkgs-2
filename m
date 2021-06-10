From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfprint-2-tod1-vfs0090: init at 0.8.5
Date: Thu, 10 Jun 2021 12:29:43 +0000
Message-ID: <126403.c858579073@nixpkgs.nixlore.dev>
In-Reply-To: <126403@nixpkgs.nixlore.dev>
References: <126403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126403#issuecomment-858579073
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cleaned this up again, extracted the patch phase into patches :)

I'm using this for fingerprint authentication on my T460p, like:
```nix
{
  services.fprintd.enable = true;
  services.fprintd.tod.enable = true;
  services.fprintd.tod.driver = pkgs.libfprint-tod-vfs0090;
  security.pam.services.valodim.fprintAuth = true;
}
```
