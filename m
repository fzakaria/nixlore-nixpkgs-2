From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mousai: init at 0.3.1
Date: Thu, 08 Apr 2021 15:15:14 +0000
Message-ID: <118498.rc609810983@nixpkgs.nixlore.dev>
In-Reply-To: <118498.rc609654054@nixpkgs.nixlore.dev>
References: <118498@nixpkgs.nixlore.dev> <118498.rc609654054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118498#discussion_r609810983
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mousai/default.nix b/pkgs/applications/audio/mousai/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    pygobject3
> +    gst-python
> +    requests
> +  ];
> +
> +  preFixup = ''
> +    wrapPythonPrograms
> +  '';

I managed to have it only double-wrapped
```
ls /nix/store/pgf869n0wjb2k9s31p1q2858wwkncijl-mousai-0.2.0/bin -a
.  ..  mousai  .mousai-wrapped  ..mousai-wrapped-wrapped
```
Took the concept from here https://github.com/NixOS/nixpkgs/blob/a230fd4368bf8d3db02800b33cbb550d21a5a1aa/pkgs/applications/misc/openlp/default.nix
