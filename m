From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1: use newScope to create package set
Date: Tue, 30 Apr 2024 18:43:35 +0000
Message-ID: <110459.c2086532060@nixpkgs.nixlore.dev>
In-Reply-To: <110459@nixpkgs.nixlore.dev>
References: <110459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110459#issuecomment-2086532060
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think #131295 fixed this by removing `rec`. I'm able to easily override `gstreamer` with the following overlay (there might be an even better way but this makes sense to me):
```nix
final: prev: {
  gst_all_1 = prev.gst_all_1 // {
      gstreamer = prev.gst_all_1.gstreamer.overrideAttrs( prev: {
        pname= prev.pname + "-foo";
      });
  };
}
```
Checking `gst_all_1.gst-plugins-base` shows that the override to `gstreamer` is pulled in without having to manual pass the new `gstreamer.
