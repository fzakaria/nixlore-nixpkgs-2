From: "JosephLucas" <JosephLucas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP to fix opensmtpd's makemap issue #100419
Date: Fri, 03 Sep 2021 21:22:31 +0000
Message-ID: <136632.c912818035@nixpkgs.nixlore.dev>
In-Reply-To: <136632@nixpkgs.nixlore.dev>
References: <136632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136632#issuecomment-912818035
X-GitHub-Login: JosephLucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The content of vm.nix to test with `nixos-shell`
```
{ pkgs, ... }: {
  services.opensmtpd = {
    enable = true;
    serverConfiguration = ''
      listen on lo
      action "outbound" relay
      match for any action "outbound"
    '';
  };
}
```
