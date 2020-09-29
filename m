From: "nova-nowiz" <nova-nowiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm-kcm doesn't install themes in the right folder
Date: Tue, 29 Sep 2020 11:27:54 +0000
Message-ID: <98997.c700641184@nixpkgs.nixlore.dev>
In-Reply-To: <98997@nixpkgs.nixlore.dev>
References: <98997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98997#issuecomment-700641184
X-GitHub-Login: nova-nowiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, here is my code for the sweet sddm theme as it was quite hard due to the github repository structure:
```
sweet = {
  pkg = rec {
    name = "Sweet";
    version = "20200929";
    src = pkgs.fetchFromGitHub {
      owner = "EliverLara";
      repo = "${name}";
      rev = "fdbedb82023f92d8622aabfbe83556315f0a0797";
      sha256 = "0yfi24i22ncg6v0qhd0gk6rym3wyigi8pcpy4mfc8qhrqx4by8bk";
      extraPostFetch = ''
        cd "$out"
        mkdir "tmp"
        shopt -s extglob dotglob
        mv !(tmp) tmp
        shopt -u dotglob
        mv tmp/kde/sddm/* .
        rm -rf tmp
      '';
    };
  };
  deps = with pkgs; [];
};
```
I learned a ton and I hope it helps someone out there :smile:
