From: "noonien" <noonien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: extraConfig goes first
Date: Sat, 17 Apr 2021 08:19:19 +0000
Message-ID: <119353.c821788029@nixpkgs.nixlore.dev>
In-Reply-To: <119353@nixpkgs.nixlore.dev>
References: <119353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119353#issuecomment-821788029
X-GitHub-Login: noonien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That works for me, however, what happens when existing configurations use this?
```
virtualisation.libvirtd.extraConfig = ''
    foo = "bar"
'';
```
Will the original content (setting the auth to polkit) be replaced? That means polkit will not be used any more, which is a breaking change, and probably a serious security flaw.
