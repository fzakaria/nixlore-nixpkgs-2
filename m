From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix(xfce.thunar): Make base package overridable
Date: Wed, 09 Aug 2023 07:09:49 +0000
Message-ID: <248095.c1670790718@nixpkgs.nixlore.dev>
In-Reply-To: <248095@nixpkgs.nixlore.dev>
References: <248095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248095#issuecomment-1670790718
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will add the maintainers to ask for a review:
@bobby285271 @romildo @muscaln

I will perform additional tests if needed but I may need guidance on the exact requirements.

For anyone wondering how you can currently still make overlays:
```nix
(
    xfce = prev.xfce.overrideScope (xfinal: xprev:  let

      thunar-wrapped = xprev.thunar-bare.override { thunarPlugins = [ {name="none";} ]; };

    in {
              
      thunar-full = thunar-wrapped.overrideAttrs (_: {
        paths = with xfinal; [
          thunar-bare
          thunar-archive-plugin
          thunar-media-tags-plugin
         ];
      });

      thunar-bare = xprev.thunar.overrideAttrs (o: {
        postPatch = o.postPatch + ''
          sed -i -e 's|<command>.*</command>|<command>xdg-terminal-exec $SHELL -c "cd %f; $SHELL"</command>|' plugins/thunar-uca/uca.xml.in
        '';
      });
)
```
Yes, it is necessary to rename the resulting package. If I ever rewrite thunar with a package that uses .override I have infinite recursion.
