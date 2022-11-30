From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebkit marked as insecure causes nixos-unstable to fail evaluation for dbus
Date: Wed, 30 Nov 2022 20:07:08 +0000
Message-ID: <203111.c1332680251@nixpkgs.nixlore.dev>
In-Reply-To: <203111@nixpkgs.nixlore.dev>
References: <203111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203111#issuecomment-1332680251
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@l0b0 You can permit the use of qtwebkit in NixOS with
```
nixpkgs.config.permittedInsecurePackages = [
  "qtwebkit-5.212.0-alpha4"
];
```
in your configuration. However, I think it should be fixed upstream so wherever this is being called, it doesn't require everyone to add that.
