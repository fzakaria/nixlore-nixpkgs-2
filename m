From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot change to ad2p bluetooth profile with pipewire
Date: Wed, 05 Aug 2020 18:07:24 +0000
Message-ID: <94223.c669348361@nixpkgs.nixlore.dev>
In-Reply-To: <94223@nixpkgs.nixlore.dev>
References: <94223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94223#issuecomment-669348361
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out pipewire doesn't support ad2p yet which is why this problem arises.
A temporary workround is to build pipewire without bluetooth support with the following overlay:
```
self: super: {
  pipewire = super.pipewire.overrideAttrs (attrs: {
    mesonFlags = attrs.mesonFlags ++ [
      "-Dbluez5=false"
      "-Dbluez-backend-native=false"
      "-Dbluez-backend-ofono=false"
    ];
  });
};
```
Then bluetooth works as normal and you can still do all the wayland screen sharing stuff
