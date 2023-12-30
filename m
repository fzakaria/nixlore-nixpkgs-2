From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Sat, 30 Dec 2023 11:43:54 +0000
Message-ID: <260006.c1872511600@nixpkgs.nixlore.dev>
In-Reply-To: <260006@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#issuecomment-1872511600
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I modified the `jitsi-meet.nix` to work with your rewritten prosody module, with reference to https://github.com/jitsi/jitsi-meet/blob/master/doc/debian/jitsi-meet-prosody/prosody.cfg.lua-jvb.example and https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/services/web-apps/jitsi-meet.nix.

It should be working just fine with your module, but I do not know if it is the correct way to set it. Please take a look.
https://github.com/amalgame21/jitsimeet-nixos-module/blob/main/jitsi-meet-aanderse-custom.nix

I still cannot get the `environmentFile` for turnserver secret to work, because it conflicts with the `jitsi-meet.nix` module which have `environmentFile` hardcoded. Now I just set the secret directly, but the secret is present in /nix/store and it may have some security risk.

@aanderse
