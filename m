From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: weechat multiline.pl broken due to legacy Pod::Select being remove from perl
Date: Thu, 21 Jan 2021 22:37:50 +0000
Message-ID: <106506.c764986338@nixpkgs.nixlore.dev>
In-Reply-To: <106506@nixpkgs.nixlore.dev>
References: <106506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106506#issuecomment-764986338
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My solution is to override `weechat` in an overlay. The relevant lines are these:
```
      plugins = with availablePlugins; [
        (perl.withPackages (p: [ p.PodParser ]))
      ] ++ [ python ];
```

Make sure you list all _types_ of plugins (e.g. Perl and Python) that you intent to use, as this overrides that setting, instead of append to default values.
