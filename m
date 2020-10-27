From: "terinjokes" <terinjokes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome-beta has broken libxkbcommon dependency
Date: Tue, 27 Oct 2020 19:58:37 +0000
Message-ID: <101782.c717503711@nixpkgs.nixlore.dev>
In-Reply-To: <101782@nixpkgs.nixlore.dev>
References: <101782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101782#issuecomment-717503711
X-GitHub-Login: terinjokes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `/nix/store/l1z222qw89s3m61s2nbgddbwnfsml2k9-google-chrome-beta-87.0.4280.27` was coming from the 20.03 release channel, where perhaps some infrastructure hasn't been backported?

Both nixos-unstable (which is currently behind 20.03) and master have working builds.

```
$ ldd /nix/store/apixpwmicmn5rhcmyx49l0pfnjplxb0f-google-chrome-beta-87.0.4280.20/share/google/chrome-beta/chrome | grep libxkbcommon
	libxkbcommon.so.0 => /nix/store/6hgr3wgfzyqqskr2h9nlz6lhwahvjpig-libxkbcommon-0.10.0/lib/libxkbcommon.so.0 (0x00007fc078b29000)
```
