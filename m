From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use `~/.xsession` unless some other session type is explicitly enabled in `configuration.nix`
Date: Fri, 28 Jul 2023 18:14:36 +0000
Message-ID: <177555.c1656135415@nixpkgs.nixlore.dev>
In-Reply-To: <177555@nixpkgs.nixlore.dev>
References: <177555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177555#issuecomment-1656135415
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dwf
I'm a bit confused, but how does this work when you only specify either a desktop or a window manager?

According to the code [here](https://github.com/NixOS/nixpkgs/blob/d7937ece5bc75bc13679a2c2ace1211bc6b55d04/nixos/modules/services/x11/display-managers/default.nix#L450-L513), it makes a cartesian product set like this:

```nix
cartesianProductOfSets { dm = dms; wm = wms; }
```

But when one of the list is empty, wouldn't this return an empty list? Does NixOS do something special to deal with this? I'm seeing checks for `name == "none"`, but I'm not sure what is setting this. A clarification would be appreciated.
