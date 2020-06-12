From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: extlinux doesn't install from nixos-rebuild
Date: Fri, 12 Jun 2020 13:47:03 +0000
Message-ID: <90182.c643279248@nixpkgs.nixlore.dev>
In-Reply-To: <90182@nixpkgs.nixlore.dev>
References: <90182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90182#issuecomment-643279248
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg since you last touched the extlinux conf builder, do you think  it would be a good idea to add an option that runs `extlinux -i /boot/extlinux` after building the conf file?

and perhaps we could rename the loader set to `extlinux` so it'd be like 
```
boot.loader.extlinux = {
  enabled = true;
  install = true;
}
```
?
