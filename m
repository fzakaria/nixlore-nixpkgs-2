From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend does not work
Date: Tue, 24 Jan 2023 11:49:50 +0000
Message-ID: <212415.c1401810695@nixpkgs.nixlore.dev>
In-Reply-To: <212415@nixpkgs.nixlore.dev>
References: <212415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212415#issuecomment-1401810695
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want a quick solution, you can set 

```nix
services.pipewire.package = pkgs.pipewire.overrideAttrs(old: {
    patches = old.patches ++ [(pkgs.fetchpatch {
        url = "https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/f62c40c205f84d70d41fef3f3d361b0e4651a50e.patch";
        revert = true;
        hash = "sha256-T8OZv9AYFTwDN0JwFHaddsum1YibCpxyxGuhx+Ogg6g=";
    })];
});
