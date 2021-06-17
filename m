From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jitsi-meet: stable/jitsi-meet_5390 -> stable/jitsi-meet_5963
Date: Thu, 17 Jun 2021 18:28:48 +0000
Message-ID: <127236.c863467154@nixpkgs.nixlore.dev>
In-Reply-To: <127236@nixpkgs.nixlore.dev>
References: <127236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127236#issuecomment-863467154
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/127236/commits/0d245614871bec72af16239464cff622671d73fc should account for the changes made in https://github.com/jitsi/jitsi-meet/commit/b6f7f8fba7ba81c5a0ab5477a1d103b7279bf38f.

There is one last issue though. The [prosody-plugins](https://github.com/jitsi/jitsi-meet/tree/stable/jitsi-meet_5963/resources/prosody-plugins) folder does not exist in the Jitsi web deb file or "https://download.jitsi.org/jitsi-meet/src/jitsi-meet-${version}.tar.bz2". The plugins folder must be included in the jitsi-meet service definition as `services.prosody.extraPluginPaths = [ "/path/to/prosody-plugins" ];`. I tested this in my deployment by just copying the folder locally and adding `extraPluginPaths = [ ./prosody-plugins ];`. Should this folder just be fetched from github, or is there a better way?
