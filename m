From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver doesn't support multiple GPU setups
Date: Sat, 09 Jan 2021 15:31:40 +0000
Message-ID: <108018.c757322052@nixpkgs.nixlore.dev>
In-Reply-To: <108018@nixpkgs.nixlore.dev>
References: <108018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108018#issuecomment-757322052
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it is possible to leave hard things as strings. The goal is to reduce the amount of string that the user with special needs must `mkForce`. 
In you specific case, I'm not xorg conf expert but this looks like reasonable:
```
{
Modeline = { "1920x1080" = [ 172.80 1920 2040 2248 2576 1080 1081 1084 1118 ]; };
Option = { DPI = "96 x 96"; }
}
```
