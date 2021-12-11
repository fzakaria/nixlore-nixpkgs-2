From: "little-dude" <little-dude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gns3-server`: Could not find a version that satisfies the requirement async-timeout==3.0.1
Date: Sat, 11 Dec 2021 22:03:33 +0000
Message-ID: <150269.c991795114@nixpkgs.nixlore.dev>
In-Reply-To: <150269@nixpkgs.nixlore.dev>
References: <150269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150269#issuecomment-991795114
X-GitHub-Login: little-dude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I can build the upgraded package with the following:
```
  postPatch = ''
    substituteInPlace requirements.txt \
      --replace "aiohttp==3.7.4.post0" "aiohttp>=3.7.4" \
      --replace "Jinja2==3.0.1" "Jinja2>=3.0.1" \
      --replace "sentry-sdk==1.3.1" "sentry-sdk>=1.4" \
      --replace "async-timeout==3.0.1" "async-timeout>=4.0" 
  '';
```
But it doesn't look right. I guess we shouldn't blindly replace pinned versions with incompatible versions. How does nixpkgs usually deals with this?
