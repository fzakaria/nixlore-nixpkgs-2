From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.openssh: rename several settings
Date: Tue, 07 Feb 2023 15:31:58 +0000
Message-ID: <211991.c1420970855@nixpkgs.nixlore.dev>
In-Reply-To: <211991@nixpkgs.nixlore.dev>
References: <211991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211991#issuecomment-1420970855
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replacing `services.openssh.cyphers` with `services.openssh.settings.Cyphers` also doesn't fix eval (value is a list of strings):
```
error: A definition for option `services.openssh.settings.Cyphers' is not of type `atom (null, bool, int, float or string)'. Definition values:
       - In `/nix/store/bisgijw38nh20kqkxa1x8f3y8jjyng2s-source/common/openssh.nix':
           [
             "chacha20-poly1305@openssh.com"
           ]
(use '--show-trace' to show detailed location information)
```

EDIT: oh, it should be `services.openssh.settings.Ciphers`, not `services.openssh.settings.Cyphers`
