From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Swaylock not getting through pam check, when installed through home-manager
Date: Fri, 04 Feb 2022 21:27:42 +0000
Message-ID: <158025.c1030362760@nixpkgs.nixlore.dev>
In-Reply-To: <158025@nixpkgs.nixlore.dev>
References: <158025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158025#issuecomment-1030362760
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this (tested via commit 554d2d8aa25b6e583575459c297ec23750adb6cb / nixos-unstable). Maybe it is related to Home Manager? It seems like you install Swaylock via NixOS but Sway via Home Manager? That should be fine but maybe there are some impurities (we usually have those mainly through /run/opengl-driver/ though but it could theoretically cause unrelated issues).

On an unrelated note: IMO Home Manager users should set `programs.sway.enable = true;` (the rest can still be configured through Home Manager). Unfortunately that probably still isn't documented (IIRC I requested that once)...

@Synthetica9 are you by any chance using that Home Manager approach too?
