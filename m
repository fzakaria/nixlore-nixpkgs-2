From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyd settings can't remap non alpha keys
Date: Thu, 08 Jun 2023 10:45:46 +0000
Message-ID: <236622.c1582355896@nixpkgs.nixlore.dev>
In-Reply-To: <236622@nixpkgs.nixlore.dev>
References: <236622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236622#issuecomment-1582355896
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leg7 you need to take non alpha keys in quotes. This is not related to keyd service but to nix language. So this works for me:
```nix
services.keyd = {
    enable = true;
    ids = [ "*" ];
    settings = {
      main = {
        "`" = "$";
};};};
```
