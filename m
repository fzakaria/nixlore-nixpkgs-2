From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx no index for virtualhost
Date: Sat, 05 Mar 2022 11:06:13 +0000
Message-ID: <162840.c1059743718@nixpkgs.nixlore.dev>
In-Reply-To: <162840@nixpkgs.nixlore.dev>
References: <162840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162840#issuecomment-1059743718
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use:
```
services.nginx.virtualHosts.default.extraConfig = ''
  index = ...;
''
```
Only the most commonly used server settings have a dedicated NixOS option, the rest can be specified via `extraConfig`.

Note that I'm not the maintainer of the nginx module. Let's ping @globin, @Izorkin instead.
