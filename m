From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 5.7.18, nixos/firefly-iii: init
Date: Sun, 21 Jan 2024 19:28:16 +0000
Message-ID: <184362.c1902736062@nixpkgs.nixlore.dev>
In-Reply-To: <184362@nixpkgs.nixlore.dev>
References: <184362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184362#issuecomment-1902736062
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes it makes update definitely easier.

Here's the derivation for it:

```nix
{ lib
, fetchFromGitHub
, php83
}:

php83.buildComposerProject (finalAttrs: {
  pname = "firefly";
  version = "6.1.7";

  src = fetchFromGitHub {
    owner = "firefly-iii";
    repo = "firefly-iii";
    rev = "v${finalAttrs.version}";
    hash = "sha256-jDiFT+qx3wfMvGplGvdTbUZM+/dHuZa7Vp4EEPhNBL4=";
  };

  vendorHash = "sha256-pmXzvMAjcZWhqg9POMwL/3YbNQZ1L4uyT/DaQUTEQlY=";

  meta = {
    changelog = "https://github.com/firefly-iii/firefly-iii/releases/tag/v${finalAttrs.version}";
    description = "Firefly III: a personal finances manager";
    homepage = "https://github.com/firefly-iii/firefly-iii";
    license = lib.licenses.agpl3;
    maintainers = with lib.maintainers; [ drupol ];
  };
})
```

Nothing else is needed.
